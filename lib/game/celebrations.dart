import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import 'records.dart';
import 'rules.dart';

/// What is worth cheering about between two looks at the game, best first.
List<String> celebrations(Game before, Game after, AppLocalizations l10n) => [
  if (after.level > before.level) l10n.celebrateLevel(after.level),
  for (final profile in after.records.profiles)
    if ((before.profiles[profile.id], after.profiles[profile.id]) case (
      final old?,
      final now?,
    )) ...[
      if (now.level > old.level)
        l10n.celebrateProfileLevel(profile.label(l10n), now.level),
      if (now.weekDone && !old.weekDone && now.weekDays > old.weekDays)
        l10n.celebrateWeek(profile.label(l10n)),
      if (profile.tracking == Tracking.timer ||
          profile.tracking == Tracking.steps)
        if (Bests.of(
          profile.id,
          after.records.sessions,
        ).beats(Bests.of(profile.id, before.records.sessions)))
          l10n.celebrateRecord(profile.label(l10n)),
    ],
  if (after.questsDone > before.questsDone)
    l10n.celebrateQuest((after.questsDone - before.questsDone) * Rules.questXp),
];
