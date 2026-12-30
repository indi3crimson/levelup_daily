import 'package:flutter/services.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import '../tracking/calories.dart';
import 'device.dart';

/// Start times survive a backup and restore, database ids may not.
String _healthId(Session s) =>
    'levelup-${s.startedAt.millisecondsSinceEpoch}-${s.profileId}';

/// The Health Connect form of a finished session, or null when it is not
/// exercise, such as office time or meditation.
Map<String, Object?>? healthRecord(
  Profile profile,
  Session s,
  AppSettings settings,
  AppLocalizations l10n,
) {
  if (s.endedAt == null) return null;
  final type = switch (profile.kind) {
    ProfileKind.jogging => 'jogging',
    ProfileKind.cycling => 'cycling',
    ProfileKind.sports => s.sport?.name ?? 'other',
    ProfileKind.custom when profile.tracking == Tracking.steps => 'other',
    ProfileKind.custom || ProfileKind.office => null,
  };
  if (type == null) return null;
  return {
    'id': _healthId(s),
    'type': type,
    'title': profile.label(l10n),
    'start': s.startedAt.millisecondsSinceEpoch,
    'end': s.endedAt!.millisecondsSinceEpoch,
    if (s.metres != null) 'metres': s.metres,
    if (s.steps != null) 'steps': s.steps,
    'calories': ?caloriesFor(profile, s, settings.weightKg),
  };
}

/// Sends what changed since [before]. The very first call after switching the
/// setting on has no [before], so it fills in the last 30 days.
Future<void> syncHealth(
  Records? before,
  Records after,
  AppSettings settings,
  AppLocalizations l10n,
  DateTime now,
) async {
  final profiles = {for (final p in after.profiles) p.id: p};
  final old = {
    for (final s in before?.sessions ?? const <Session>[])
      if (s.endedAt != null) s.id: s,
  };
  final oldest = now.subtract(const Duration(days: 30));
  final changed = [
    for (final s in after.sessions)
      if (before == null ? s.startedAt.isAfter(oldest) : old[s.id] != s)
        ?healthRecord(profiles[s.profileId]!, s, settings, l10n),
  ];
  final left = {for (final s in after.sessions) s.id};
  try {
    if (changed.isNotEmpty) await Device.healthWrite(changed);
    for (final s in old.values) {
      if (!left.contains(s.id)) await Device.healthDelete(_healthId(s));
    }
  } on PlatformException {
    // The session itself is safe here. Health Connect may be updating.
  }
}
