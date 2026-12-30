import 'dart:async';

import '../data/database.dart';
import '../device/device.dart';
import '../settings/settings_scope.dart';
import 'motion_log.dart';
import 'motion_tracker.dart';

/// Says each new kilometre or mile once.
class SplitAnnouncer {
  int? _last;

  /// The first call only notes where the session already is, so reopening the
  /// app does not repeat old news.
  String? check(
    Units units,
    double metres,
    Duration time, {
    required bool asSpeed,
  }) {
    final whole = metres ~/ units.metresPerUnit;
    final last = _last;
    _last = whole;
    if (last == null || whole <= last || time == Duration.zero) return null;
    final l10n = units.l10n;
    final distance = units.miles
        ? l10n.spokenMiles(whole)
        : l10n.spokenKm(whole);
    if (asSpeed) {
      final speed = units.speed(metres, time);
      return l10n.splitSpokenSpeed(
        distance,
        units.miles ? l10n.spokenMph(speed) : l10n.spokenKmh(speed),
      );
    }
    final pace = units.paceOf(metres, time);
    final minutes = pace.inMinutes, seconds = pace.inSeconds % 60;
    return l10n.splitSpoken(
      distance,
      units.miles
          ? l10n.spokenPaceMile(minutes, seconds)
          : l10n.spokenPaceKm(minutes, seconds),
    );
  }
}

/// Active time with standing still taken out, when the setting is on.
Duration movingTime(Session session, MotionLog log, {required bool autoPause}) {
  final time =
      session.elapsed(DateTime.now()) -
      Duration(seconds: autoPause ? log.stillSeconds : 0);
  return time.isNegative ? Duration.zero : time;
}

/// Speaks distance updates during a plain jogging or cycling session.
/// Routines announce their own.
class Coach {
  StreamSubscription<MotionLog>? _following;
  Session? _session;

  /// Call whenever the open sessions or the settings change.
  void follow(
    Session? session,
    Profile? profile,
    AppSettings settings,
    Units units,
  ) {
    if (session == _session) return;
    final sameSession = session?.id == _session?.id;
    _session = session;
    // Pausing and resuming changes the row but not the distance log.
    if (sameSession) return;
    _following?.cancel();
    _following = null;
    if (session == null || profile == null) return;
    final splits = SplitAnnouncer();
    _following =
        MotionTracker.follow(
          profile,
          session.id,
          stride: settings.strideMetres,
        ).listen((log) {
          final text = splits.check(
            units,
            log.metres,
            movingTime(_session!, log, autoPause: settings.autoPause),
            asSpeed: profile.kind == ProfileKind.cycling,
          );
          if (text == null) return;
          Device.vibrate(200);
          Device.speak(text);
        });
  }

  void dispose() => _following?.cancel();
}
