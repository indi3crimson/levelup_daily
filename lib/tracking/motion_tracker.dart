import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import 'motion_log.dart';

extension MotionNeeds on Profile {
  bool get wantsSteps => tracking == Tracking.steps;
  bool get wantsLocation =>
      kind == ProfileKind.jogging || kind == ProfileKind.cycling;
  bool get wantsMotion => wantsSteps || wantsLocation;

  double get maxSpeed => kind == ProfileKind.cycling ? 35 : 12;
}

/// The only Dart code that talks to the Android tracking service.
abstract final class MotionTracker {
  static const _channel = MethodChannel('levelup/tracking');

  /// Asks for whatever is missing. Refusing is fine: tracking uses what it has.
  static Future<void> requestPermissions(Profile profile) =>
      _channel.invokeMethod('requestPermissions', {
        'location': profile.wantsLocation,
        'steps': profile.wantsSteps,
      });

  /// Safe to call again for a session that is already being tracked.
  static Future<void> start(
    Profile profile,
    Session session,
    AppLocalizations l10n,
  ) => _start(
    profile,
    session.id,
    title: l10n.runningNow(profile.label(l10n)),
    clockStart: DateTime.now().subtract(session.elapsed(DateTime.now())),
    l10n: l10n,
  );

  /// Tracks a whole routine. Between moving steps, [setReading] rests the
  /// sensors while the service stays alive.
  static Future<void> startRun(
    Profile jogging,
    RoutineRun run,
    AppLocalizations l10n, {
    required bool reading,
  }) => _start(
    jogging,
    runLogId(run),
    title: run.title,
    clockStart: run.startedAt,
    l10n: l10n,
    reading: reading,
  );

  /// Session ids are positive, so a run without a session cannot clash.
  static int runLogId(RoutineRun run) => run.jogSessionId ?? -run.id;

  static Future<void> setReading(bool on) =>
      _channel.invokeMethod('setReading', on);

  static Future<void> _start(
    Profile profile,
    int logId, {
    required String title,
    required DateTime clockStart,
    required AppLocalizations l10n,
    bool reading = true,
  }) => _channel.invokeMethod('start', {
    'session': logId,
    'reading': reading,
    'location': profile.wantsLocation,
    'steps': profile.wantsSteps,
    'title': title,
    'channelName': l10n.trackingChannel,
    'clockStart': clockStart.millisecondsSinceEpoch,
  });

  static Future<void> stop() => _channel.invokeMethod('stop');

  static Future<File> _file(int sessionId) async =>
      File((await _channel.invokeMethod<String>('trackPath', sessionId))!);

  static Future<MotionLog> read(
    Profile profile,
    int sessionId, {
    required double? stride,
    DateTime? until,
  }) async {
    final log = MotionLog(
      maxSpeed: profile.maxSpeed,
      until: until,
      stride: stride ?? MotionLog.defaultStride,
    );
    final file = await _file(sessionId);
    if (await file.exists()) {
      (await file.readAsLines()).forEach(log.add);
    }
    return log;
  }

  /// Yields the growing log about once a second, reading only what is new.
  static Stream<MotionLog> follow(
    Profile profile,
    int sessionId, {
    required double? stride,
  }) async* {
    final log = MotionLog(
      maxSpeed: profile.maxSpeed,
      stride: stride ?? MotionLog.defaultStride,
    );
    final file = await _file(sessionId);
    var offset = 0;
    var partial = '';
    while (true) {
      if (await file.exists()) {
        final length = await file.length();
        if (length > offset) {
          final chunk = await file.openRead(offset, length).toList();
          final text = partial + ascii.decode(chunk.expand((c) => c).toList());
          final lines = text.split('\n');
          partial = lines.removeLast();
          lines.forEach(log.add);
          offset = length;
        }
      }
      yield log;
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }

  static Future<void> deleteLog(int sessionId) async {
    final file = await _file(sessionId);
    if (await file.exists()) await file.delete();
  }
}
