import '../l10n/app_localizations.dart';
import 'badges.dart';
import 'rules.dart';

extension DailyQuestText on DailyQuest {
  String label(AppLocalizations l10n) => switch (this) {
    DailyQuest.twentyMinutes => l10n.questTwentyMinutes,
    DailyQuest.thirtyMinutes => l10n.questThirtyMinutes,
    DailyQuest.twoSessions => l10n.questTwoSessions,
    DailyQuest.twoProfiles => l10n.questTwoProfiles,
    DailyQuest.fifteenInOne => l10n.questFifteenInOne,
  };
}

extension WeeklyQuestText on WeeklyQuest {
  String label(AppLocalizations l10n) => switch (this) {
    WeeklyQuest.fourDays => l10n.questFourDays,
    WeeklyQuest.twoHours => l10n.questTwoHours,
    WeeklyQuest.threeProfiles => l10n.questThreeProfiles,
    WeeklyQuest.fiveDays => l10n.questFiveDays,
  };
}

extension BadgeText on Badge {
  String label(AppLocalizations l10n) => switch (this) {
    Badge.firstStep => l10n.badgeFirstStep,
    Badge.level5 => l10n.badgeLevel5,
    Badge.level10 => l10n.badgeLevel10,
    Badge.level25 => l10n.badgeLevel25,
    Badge.streak4 => l10n.badgeStreak4,
    Badge.streak12 => l10n.badgeStreak12,
    Badge.streak26 => l10n.badgeStreak26,
    Badge.run5k => l10n.badgeRun5k,
    Badge.run10k => l10n.badgeRun10k,
    Badge.distance50 => l10n.badgeDistance50,
    Badge.distance250 => l10n.badgeDistance250,
    Badge.quests10 => l10n.badgeQuests10,
    Badge.quests50 => l10n.badgeQuests50,
    Badge.wins10 => l10n.badgeWins10,
    Badge.earlyBird => l10n.badgeEarlyBird,
    Badge.allRounder => l10n.badgeAllRounder,
    Badge.routines10 => l10n.badgeRoutines10,
    Badge.courseDone => l10n.badgeCourseDone,
  };
}
