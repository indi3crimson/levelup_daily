import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/data/database.dart';
import 'package:levelupdaily/l10n/app_localizations_en.dart';
import 'package:levelupdaily/plan/courses.dart';
import 'package:levelupdaily/plan/routine.dart';
import 'package:levelupdaily/plan/run_controller.dart';
import 'package:levelupdaily/plan/templates.dart';
import 'package:levelupdaily/tracking/motion_log.dart';

import 'helpers.dart';

void main() {
  final start = DateTime(2026, 7, 15, 6);
  DateTime after(int seconds) => start.add(Duration(seconds: seconds));
  const warmUp = RoutineStep(
    name: 'Warm up',
    emoji: '🔥',
    end: StepEnd.time,
    amount: 60,
  );
  const jog = RoutineStep(name: 'Lap', emoji: '🏃', move: Move.runWalk);
  const walk = RoutineStep(
    name: 'Walk',
    emoji: '🚶',
    move: Move.walk,
    end: StepEnd.distance,
    amount: 400,
  );

  test('laps repeat their steps in order and survive storage', () {
    final blocks = <Block>[
      (laps: 1, steps: [walk]),
      (laps: 2, steps: [jog, warmUp]),
    ];
    final steps = decodeSteps(
      encodeSteps(flatten(decodeBlocks(encodeBlocks(blocks)))),
    );
    expect(
      [for (final s in steps) '${s.name} ${s.lap}/${s.laps}'],
      ['Walk 1/1', 'Lap 1/2', 'Warm up 1/2', 'Lap 2/2', 'Warm up 2/2'],
    );
    expect((steps.first.end, steps.first.amount), (StepEnd.distance, 400));
  });

  group('a run', () {
    late AppDatabase db;
    setUp(() => db = memoryDatabase());
    tearDown(() => db.close());

    Future<RoutineRun> begin(List<RoutineStep> steps) =>
        db.startRun(title: 'Test', emoji: '🔁', steps: steps, at: start);

    test('catches up on timed steps after the app was closed', () async {
      final steps = [warmUp, warmUp, jog, warmUp];
      final run = (await begin(steps)).caughtUp(steps, after(1000), 0);
      // It stops at the step that only a tap can end.
      expect(run.stepIndex, 2);
      expect(run.stepStartedAt, after(120));
      expect([for (final e in decodeLog(run.log)) e.seconds], [60, 60]);
    });

    test('leaves pauses out of a timed step', () async {
      final steps = [warmUp];
      final paused = (await begin(steps)).copyWith(pausedAt: Value(after(20)));
      expect(paused.caughtUp(steps, after(500), 0).stepIndex, 0);
      final resumed = paused.copyWith(
        pausedAt: const Value(null),
        stepPausedSeconds: 100,
      );
      expect(resumed.caughtUp(steps, after(159), 0).stepIndex, 0);
      expect(resumed.caughtUp(steps, after(161), 0).stepIndex, 1);
    });

    test('ends a distance step on its own distance', () async {
      final steps = [walk, walk];
      var run = await begin(steps);
      expect(run.caughtUp(steps, after(300), 399).stepIndex, 0);
      run = run.caughtUp(steps, after(300), 410);
      expect((run.stepIndex, run.stepMetres), (1, 410));
      expect(run.caughtUp(steps, after(500), 800).stepIndex, 1);
      expect(run.caughtUp(steps, after(500), 811).stepIndex, 2);
    });

    test('adds up only the jogging half of a jog-and-walk step', () async {
      var run = await begin([jog]);
      run = run.copyWith(
        jogging: false,
        phaseAt: 100,
        jogSeconds: run.jogSecondsAt(100),
      );
      run = run.copyWith(
        jogging: true,
        phaseAt: 160,
        jogSeconds: run.jogSecondsAt(160),
      );
      run = run.advanced([jog], after(200), 500);
      final entry = decodeLog(run.log).single;
      expect((entry.seconds, entry.jogSeconds, entry.metres), (200, 140, 500));
    });

    test('saves moving time to Jogging and the rest where linked', () async {
      final meditation = await customProfile(db, Tracking.timer);
      final pushUps = await customProfile(db, Tracking.counter, goal: 10);
      final steps = [
        jog,
        RoutineStep(
          name: 'Meditate',
          emoji: '🧘',
          end: StepEnd.time,
          amount: 600,
          profileId: meditation,
        ),
        RoutineStep(
          name: 'Push-ups',
          emoji: '💪',
          end: StepEnd.reps,
          amount: 12,
          profileId: pushUps,
        ),
        warmUp,
        jog,
      ];
      var run = await begin(steps);
      run = run.advanced(steps, after(300), 0);
      run = run.advanced(steps, after(900), 0);
      run = run.advanced(steps, after(930), 0);
      run = run.advanced(steps, after(990), 0);
      run = run.advanced(steps, after(1290), 0);
      await db.finishRun(run, motion: MotionLog(maxSpeed: 12)..steps = 900);

      final jogging = await db.joggingProfile();
      final jogged = (await db.watchSessions(jogging.id).first).single;
      expect(jogged.elapsed(after(9999)).inSeconds, 600);
      expect(jogged.steps, 900);
      final sat = (await db.watchSessions(meditation).first).single;
      expect(sat.elapsed(after(9999)).inSeconds, 600);
      expect((await db.watchSessions(pushUps).first).single.count, 12);
      expect(await db.watchOpenSessions().first, isEmpty);
      expect(await db.watchActiveRun().first, isNull);
    });

    test('blocks other sessions, but not the office', () async {
      final sports = await profileOf(db, ProfileKind.sports);
      final office = await profileOf(db, ProfileKind.office);
      final run = await begin([warmUp]);
      await expectLater(
        db.startSession(sports, start),
        throwsA(isA<RoutineRunning>()),
      );
      await db.startSession(office, start);
      await db.discardRun(run);
      await db.startSession(sports, start);
      await expectLater(begin([jog]), throwsA(isA<SessionConflict>()));
    });

    test('moves a course on only when the workout was completed', () async {
      Future<int> next() async => (await db.watchEnrolment('c').first)!.nextDay;
      Future<RoutineRun> workout() => db.startRun(
        title: 'T',
        emoji: '🔁',
        steps: [warmUp, warmUp],
        at: start,
        courseKey: 'c',
        courseDay: 4,
      );
      await db.setCourseDay('c', 4);
      await db.finishRun(
        (await workout()).advanced([warmUp, warmUp], after(60), 0),
      );
      expect(await next(), 4);
      final done = (await workout()).caughtUp([warmUp, warmUp], after(200), 0);
      await db.finishRun(done);
      expect(await next(), 5);
      // Repeating an old workout does not move the course.
      final again = (await workout()).caughtUp([warmUp, warmUp], after(200), 0);
      await db.finishRun(again);
      expect(await next(), 5);
    });
  });

  test('built-in courses have three workouts a week and find a place', () {
    final courses = builtInCourses(AppLocalizationsEn());
    expect([for (final c in courses) c.weeks.length], [8, 8, 10]);
    for (final course in courses) {
      expect(course.weeks.every((w) => w.length == 3), isTrue);
      expect(course.placeOf(4), (week: 2, day: 2));
      expect(course.firstOf(2), 6);
    }
  });

  test('a deleted routine drops out of a custom course', () {
    const course = Course(id: 1, name: 'C', emoji: '🎯', weeks: '[[1,2],[2]]');
    const routine = Routine(id: 1, name: 'R', emoji: '🔁', blocks: '[]');
    expect(customCourse(course, const [routine]).weeks, hasLength(1));
  });

  testWidgets('the morning template can be saved, run and finished', (
    tester,
  ) async {
    final db = memoryDatabase();
    final calls = await pumpApp(tester, db);
    await tester.tap(find.text('Plan'));
    await tester.pumpAndSettle();
    expect(find.text('8 weeks · 24 workouts'), findsNWidgets(2));
    await tester.tap(find.text('New routine'));
    await tester.pumpAndSettle();
    expect(find.text('4 steps · about 45 min'), findsOneWidget);
    await tester.tap(find.text('Morning at the park'));
    await tester.pumpAndSettle();
    expect(find.text('Repeat 2 times'), findsOneWidget);
    expect(find.text('Bench push-ups'), findsOneWidget);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Start Morning at the park'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final steps = flatten(templates(AppLocalizationsEn()).first.blocks);
    expect(find.text('Pre-workout drink'), findsOneWidget);
    expect(find.text('Step 1 of ${steps.length}'), findsOneWidget);
    expect(calls.any((c) => c.method == 'start'), isTrue);
    for (var i = 0; i < steps.length; i++) {
      await tester.tap(find.text('Next'));
      await tester.pump();
      await tester.pump();
    }
    expect(find.text('Routine done!'), findsOneWidget);
    expect([
      for (final c in calls)
        if (c.method == 'speak') c.arguments,
    ], containsAll(['Walk to the park, 400 metres', 'Warm up, 5 minutes']));
    await closeApp(tester);
    await tester.pump(const Duration(seconds: 2));
  });
}
