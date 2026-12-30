import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../data/database.dart';
import '../device/device.dart';
import '../settings/settings_scope.dart';
import '../tracking/coach.dart';
import '../tracking/motion_log.dart';
import '../tracking/motion_tracker.dart';
import 'routine.dart';

extension RunTime on RoutineRun {
  /// Seconds in the current step, without pauses.
  int stepSeconds(DateTime now) =>
      (pausedAt ?? now).difference(stepStartedAt).inSeconds - stepPausedSeconds;

  int jogSecondsAt(int stepSeconds) =>
      jogSeconds + (jogging ? stepSeconds - phaseAt : 0);

  /// The run after its current step ended at [at].
  RoutineRun advanced(List<RoutineStep> steps, DateTime at, double metres) {
    final step = steps[stepIndex];
    final seconds = stepSeconds(at);
    final entry = (
      step: step,
      start: stepStartedAt,
      end: pausedAt ?? at,
      seconds: seconds < 0 ? 0 : seconds,
      jogSeconds: switch (step.move) {
        Move.runWalk => jogSecondsAt(seconds),
        Move.jog => seconds,
        Move.walk || Move.still => 0,
      },
      metres: step.moves && metres > stepMetres
          ? (metres - stepMetres).round()
          : 0,
    );
    return copyWith(
      stepIndex: stepIndex + 1,
      stepStartedAt: at,
      stepPausedSeconds: 0,
      pausedAt: const Value(null),
      stepMetres: metres,
      jogging: true,
      phaseAt: 0,
      jogSeconds: 0,
      log: encodeLog([...decodeLog(log), entry]),
    );
  }

  /// Ends every timed step whose time is up. After the app was closed for a
  /// while that can be several, each ending when it should have.
  RoutineRun caughtUp(List<RoutineStep> steps, DateTime now, double metres) {
    var run = this;
    while (run.stepIndex < steps.length && run.pausedAt == null) {
      final step = steps[run.stepIndex];
      if (step.end == StepEnd.time && run.stepSeconds(now) >= step.amount) {
        final end = run.stepStartedAt.add(
          Duration(seconds: run.stepPausedSeconds + step.amount),
        );
        run = run.advanced(steps, end, metres);
      } else if (step.end == StepEnd.distance &&
          metres - run.stepMetres >= step.amount) {
        run = run.advanced(steps, now, metres);
      } else {
        break;
      }
    }
    return run;
  }
}

/// Drives the active routine. It lives above the screens, so steps keep
/// changing while the run page is closed or the phone is locked.
class RunController extends ChangeNotifier {
  RunController(this.db) {
    _runs = db.watchActiveRun().listen(_loaded);
  }

  final AppDatabase db;

  /// Set by the shell on every build, before anything can run.
  late AppSettings settings;
  late Units units;

  late final StreamSubscription<RoutineRun?> _runs;
  StreamSubscription<MotionLog>? _following;
  Timer? _timer;
  var _splits = SplitAnnouncer();
  bool _busy = false;

  RoutineRun? run;
  List<RoutineStep> steps = const [];
  MotionLog? motion;

  double get metres => motion?.metres ?? 0;
  bool get finished => run != null && run!.stepIndex >= steps.length;
  RoutineStep? get step =>
      run == null || finished ? null : steps[run!.stepIndex];

  Future<void> start({
    required String title,
    required String emoji,
    required List<RoutineStep> steps,
    int? routineId,
    String? courseKey,
    int? courseDay,
  }) async {
    if (steps.any((s) => s.moves)) {
      await MotionTracker.requestPermissions(await db.joggingProfile());
    }
    final started = await db.startRun(
      title: title,
      emoji: emoji,
      steps: steps,
      at: DateTime.now(),
      routineId: routineId,
      courseKey: courseKey,
      courseDay: courseDay,
    );
    await _loaded(started);
    _announce();
  }

  Future<void> _loaded(RoutineRun? loaded) async {
    if (loaded?.id == run?.id) return;
    run = loaded;
    motion = null;
    _splits = SplitAnnouncer();
    _timer?.cancel();
    _timer = null;
    final stopping = _following?.cancel();
    _following = null;
    if (loaded == null) {
      steps = const [];
      notifyListeners();
      await stopping;
      return;
    }
    steps = decodeSteps(loaded.steps);
    notifyListeners();
    if (finished) return;
    final jogging = await db.joggingProfile();
    // Also after a relaunch, in case Android ended the service meanwhile.
    await MotionTracker.startRun(
      jogging,
      loaded,
      units.l10n,
      reading: _shouldRead,
    );
    if (run?.id != loaded.id) return;
    if (loaded.jogSessionId case final id?) {
      _following = MotionTracker.follow(
        jogging,
        id,
        stride: settings.strideMetres,
      ).listen((log) => motion = log);
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  bool get _shouldRead =>
      run != null && run!.pausedAt == null && (step?.moves ?? false);

  void _tick() {
    final now = DateTime.now(), run = this.run;
    if (run == null || _busy || finished) return;
    // After a relaunch, wait for the log so distances are not measured from 0.
    if (run.jogSessionId != null && motion == null) return;
    final next = run.caughtUp(steps, now, metres);
    if (next.stepIndex != run.stepIndex) {
      _change(next);
      return;
    }
    if (run.pausedAt == null) {
      final step = steps[run.stepIndex];
      final left = step.amount - run.stepSeconds(now);
      if (step.end == StepEnd.time && left > 0 && left <= 3) {
        Device.vibrate(80);
      }
      if (step.moves && settings.voice) {
        final split = _splits.check(
          units,
          metres,
          Duration(seconds: movingSeconds(now)),
          asSpeed: false,
        );
        if (split != null) {
          Device.vibrate(200);
          Device.speak(split);
        }
      }
    }
    notifyListeners();
  }

  /// Time spent walking and jogging so far.
  int movingSeconds(DateTime now) {
    final run = this.run!;
    final done = decodeLog(run.log)
        .where((e) => e.step.moves)
        .fold(0, (sum, e) => sum + e.seconds);
    return done + (step?.moves ?? false ? run.stepSeconds(now) : 0);
  }

  Future<void> _change(RoutineRun next) async {
    final newStep = next.stepIndex != run?.stepIndex;
    run = next;
    _busy = true;
    if (newStep) _announce();
    notifyListeners();
    try {
      await db.saveRun(next);
      await MotionTracker.setReading(_shouldRead);
    } finally {
      _busy = false;
    }
  }

  void _announce() {
    Device.vibrate(400);
    if (!settings.voice) return;
    final l10n = units.l10n, step = this.step;
    if (step == null) {
      Device.speak(l10n.routineDone);
      return;
    }
    final amount = switch (step.end) {
      StepEnd.time when step.amount % 60 == 0 => l10n.speakMinutes(
        step.amount ~/ 60,
      ),
      StepEnd.time when step.amount < 60 => l10n.speakSeconds(step.amount),
      StepEnd.time =>
        '${l10n.speakMinutes(step.amount ~/ 60)} '
            '${l10n.speakSeconds(step.amount % 60)}',
      StepEnd.distance => l10n.speakMetres(step.amount),
      StepEnd.reps => '${step.amount}',
      StepEnd.tap => null,
    };
    Device.speak([step.name, ?amount].join(', '));
  }

  Future<void> next() async {
    if (_busy || run == null || finished) return;
    await _change(run!.advanced(steps, DateTime.now(), metres));
  }

  Future<void> togglePause() async {
    final run = this.run;
    if (_busy || run == null || finished) return;
    final now = DateTime.now();
    await _change(
      run.pausedAt == null
          ? run.copyWith(pausedAt: Value(now))
          : run.copyWith(
              pausedAt: const Value(null),
              stepPausedSeconds:
                  run.stepPausedSeconds +
                  now.difference(run.pausedAt!).inSeconds,
            ),
    );
  }

  /// Switches a jog-and-walk step between its two halves.
  Future<void> toggleJog() async {
    final run = this.run;
    if (_busy || run == null || finished) return;
    final seconds = run.stepSeconds(DateTime.now());
    final next = run.copyWith(
      jogging: !run.jogging,
      phaseAt: seconds,
      jogSeconds: run.jogSecondsAt(seconds),
    );
    if (settings.voice) {
      final l10n = units.l10n;
      Device.speak(next.jogging ? l10n.moveJog : l10n.moveWalk);
    }
    await _change(next);
  }

  /// Saves the run, including the part of the current step done so far.
  Future<void> finish() async {
    final run = this.run;
    if (run == null || _busy) return;
    _busy = true;
    try {
      final partial = finished
          ? run
          : run.copyWith(log: run.advanced(steps, DateTime.now(), metres).log);
      await MotionTracker.stop();
      MotionLog? log;
      if (run.jogSessionId case final id?) {
        log = await MotionTracker.read(
          await db.joggingProfile(),
          id,
          stride: settings.strideMetres,
        );
      }
      await db.finishRun(partial, motion: log, autoPause: settings.autoPause);
      // Only once everything is safely stored.
      await MotionTracker.deleteLog(MotionTracker.runLogId(run));
      await _loaded(null);
    } finally {
      _busy = false;
    }
  }

  Future<void> discard() async {
    final run = this.run;
    if (run == null || _busy) return;
    _busy = true;
    try {
      await MotionTracker.stop();
      await db.discardRun(run);
      await MotionTracker.deleteLog(MotionTracker.runLogId(run));
      await _loaded(null);
    } finally {
      _busy = false;
    }
  }

  @override
  void dispose() {
    _runs.cancel();
    _following?.cancel();
    _timer?.cancel();
    super.dispose();
  }
}
