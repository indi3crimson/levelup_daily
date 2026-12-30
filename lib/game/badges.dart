import '../data/database.dart';
import 'rules.dart';

/// Stored by name, so names must not change after release.
enum Badge {
  firstStep('👣'),
  level5('🌟'),
  level10('🚀'),
  level25('👑'),
  streak4('🔥'),
  streak12('⚡'),
  streak26('💎'),
  run5k('🏅'),
  run10k('🥇'),
  distance50('🗺️'),
  distance250('🌍'),
  quests10('🎯'),
  quests50('🏆'),
  wins10('🎖️'),
  earlyBird('🌅'),
  allRounder('🎪'),
  routines10('🔁'),
  courseDone('🎓');

  const Badge(this.emoji);

  final String emoji;
}

/// Badges the current records qualify for. [finishedCourse] needs the course
/// lengths, which the rules do not know.
Set<Badge> badgesFor(Game game, {required bool finishedCourse}) {
  final sessions = game.records.sessions.where((s) => s.endedAt != null);
  final kinds = {for (final p in game.records.profiles) p.id: p.kind};
  final streak = game.profiles.values.fold(
    0,
    (best, p) => p.bestStreak > best ? p.bestStreak : best,
  );
  final metres = sessions.fold(0.0, (sum, s) => sum + (s.metres ?? 0));
  bool ran(double distance) => sessions.any(
    (s) =>
        kinds[s.profileId] == ProfileKind.jogging &&
        (s.metres ?? 0) >= distance,
  );
  return {
    if (sessions.isNotEmpty) Badge.firstStep,
    if (game.level >= 5) Badge.level5,
    if (game.level >= 10) Badge.level10,
    if (game.level >= 25) Badge.level25,
    if (streak >= 4) Badge.streak4,
    if (streak >= 12) Badge.streak12,
    if (streak >= 26) Badge.streak26,
    if (ran(5000)) Badge.run5k,
    if (ran(10000)) Badge.run10k,
    if (metres >= 50000) Badge.distance50,
    if (metres >= 250000) Badge.distance250,
    if (game.questsDone >= 10) Badge.quests10,
    if (game.questsDone >= 50) Badge.quests50,
    if (sessions.where((s) => s.result == MatchResult.win).length >= 10)
      Badge.wins10,
    if (sessions.any(
      (s) =>
          kinds[s.profileId] != ProfileKind.office &&
          s.startedAt.hour >= 4 &&
          s.startedAt.hour < 7,
    ))
      Badge.earlyBird,
    if (game.profiles.values.where((p) => p.activeDays.isNotEmpty).length >= 4)
      Badge.allRounder,
    if (game.records.runs.length >= 10) Badge.routines10,
    if (finishedCourse) Badge.courseDone,
  };
}
