import '../attendance/attendance.dart';
import '../data/database.dart';
import '../game/rules.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import 'device.dart';

/// Everything to remind about in the next two weeks. It is planned again each
/// time the app opens or something is recorded, so a day that is already done
/// is not nagged about, and an app nobody opens any more goes quiet.
List<Alarm> planAlarms(Game game, AppLocalizations l10n, DateTime now) {
  final alarms = <Alarm>[];
  for (final profile in game.records.profiles) {
    final title = '${profile.face} ${profile.label(l10n)}';
    final state = game.profiles[profile.id]!;
    if (profile.reminderAt case final minutes?) {
      for (var i = 0; i < 14; i++) {
        final day = addDays(now, i);
        final at = DateTime(
          day.year,
          day.month,
          day.day,
          minutes ~/ 60,
          minutes % 60,
        );
        if (!at.isAfter(now) ||
            !isOnDay(profile.reminderDays, day) ||
            state.activeDays.contains(dayKey(day))) {
          continue;
        }
        alarms.add((
          at: at,
          profileId: profile.id,
          title: title,
          body: state.streak > 0
              ? l10n.reminderStreak(state.streak)
              : l10n.reminderBody,
        ));
      }
    }
    if (profile.kind != ProfileKind.office) continue;
    for (final s in game.records.sessions) {
      if (s.profileId != profile.id || s.endedAt != null) continue;
      final at = s.startedAt.add(const Duration(hours: 10));
      if (at.isAfter(now)) {
        alarms.add((
          at: at,
          profileId: profile.id,
          title: title,
          body: l10n.reminderCheckOut,
        ));
      }
    }
  }
  return alarms;
}
