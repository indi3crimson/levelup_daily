import '../data/database.dart';

/// Every number and formula of the game. XP is never stored: it is worked out
/// from the records, so editing or deleting one corrects everything.
abstract final class Rules {
  static const xpPerMinute = 1;
  static const dailyCap = 120;
  static const checkInXp = 20;
  static const counterGoalXp = 10;
  static const questXp = 50;

  /// Moving on from level N costs 100 x N XP.
  static int levelFor(int xp) {
    var level = 1, left = xp;
    while (left >= 100 * level) {
      left -= 100 * level;
      level++;
    }
    return level;
  }

  static int xpAtLevel(int level) => 50 * level * (level - 1);
}

DateTime dayOf(DateTime at) => DateTime(at.year, at.month, at.day);

DateTime mondayOf(DateTime at) =>
    DateTime(at.year, at.month, at.day - at.weekday + 1);

DateTime addDays(DateTime day, int days) =>
    DateTime(day.year, day.month, day.day + days);

/// Whole days since 1970, the same in every time zone.
int dayNumber(DateTime day) =>
    DateTime.utc(day.year, day.month, day.day).millisecondsSinceEpoch ~/
    Duration.millisecondsPerDay;

enum DailyQuest {
  twentyMinutes(20),
  thirtyMinutes(30),
  twoSessions(2),
  twoProfiles(2),
  fifteenInOne(15);

  const DailyQuest(this.target);

  final int target;

  // Past quests are worked out again from the date, so reordering, adding or
  // removing one would change XP people already have.
  static DailyQuest on(DateTime day) => values[dayNumber(day) % values.length];

  int progress(DayRecord day) => switch (this) {
    twentyMinutes || thirtyMinutes => day.minutes,
    twoSessions => day.records,
    twoProfiles => day.profiles.length,
    fifteenInOne => day.longest,
  };
}

enum WeeklyQuest {
  fourDays(4),
  twoHours(120),
  threeProfiles(3),
  fiveDays(5);

  const WeeklyQuest(this.target);

  final int target;

  static WeeklyQuest on(DateTime monday) =>
      values[(dayNumber(monday) ~/ 7) % values.length];

  int progress(List<DayRecord> days) => switch (this) {
    fourDays || fiveDays => days.where((d) => d.records > 0).length,
    twoHours => days.fold(0, (sum, d) => sum + d.minutes),
    threeProfiles => {for (final d in days) ...d.profiles}.length,
  };
}

/// What happened on one day across all profiles, for the quests.
class DayRecord {
  int minutes = 0;
  int records = 0;
  int longest = 0;
  final Set<int> profiles = {};
}

class ProfileGame {
  ProfileGame({
    required this.xp,
    required this.streak,
    required this.bestStreak,
    required this.activeDays,
    required this.weekDays,
    required this.weekTarget,
    required this.lastActive,
  });

  final int xp;

  /// Weeks in a row that hit the target.
  final int streak;
  final int bestStreak;

  /// `dayKey`s with something recorded.
  final Set<String> activeDays;
  final int weekDays;
  final int weekTarget;
  final DateTime? lastActive;

  int get level => Rules.levelFor(xp);
  bool get weekDone => weekDays >= weekTarget;
}

class Game {
  Game._({
    required this.now,
    required this.records,
    required this.profiles,
    required this.questXp,
    required this.questsDone,
    required this.daily,
    required this.dailyProgress,
    required this.weekly,
    required this.weeklyProgress,
  });

  factory Game.of(Records records, DateTime now) {
    final days = <DateTime, DayRecord>{};
    final games = <int, ProfileGame>{};
    final byProfile = <int, List<Session>>{};
    for (final s in records.sessions) {
      if (s.endedAt != null) (byProfile[s.profileId] ??= []).add(s);
    }
    for (final profile in records.profiles) {
      games[profile.id] = _profileGame(
        profile,
        byProfile[profile.id] ?? const [],
        records.marks[profile.id] ?? const {},
        days,
        now,
      );
    }

    var questsDone = 0;
    final weeks = <DateTime, List<DayRecord>>{};
    for (final MapEntry(key: day, value: record) in days.entries) {
      (weeks[mondayOf(day)] ??= []).add(record);
      final quest = DailyQuest.on(day);
      if (quest.progress(record) >= quest.target) questsDone++;
    }
    for (final MapEntry(key: monday, value: week) in weeks.entries) {
      final quest = WeeklyQuest.on(monday);
      if (quest.progress(week) >= quest.target) questsDone++;
    }

    final daily = DailyQuest.on(now), monday = mondayOf(now);
    final weekly = WeeklyQuest.on(monday);
    return Game._(
      now: now,
      records: records,
      profiles: games,
      questXp: questsDone * Rules.questXp,
      questsDone: questsDone,
      daily: daily,
      dailyProgress: daily.progress(days[dayOf(now)] ?? DayRecord()),
      weekly: weekly,
      weeklyProgress: weekly.progress(weeks[monday] ?? const []),
    );
  }

  final DateTime now;
  final Records records;
  final Map<int, ProfileGame> profiles;
  final int questXp;
  final int questsDone;
  final DailyQuest daily;
  final int dailyProgress;
  final WeeklyQuest weekly;
  final int weeklyProgress;

  late final int xp = profiles.values.fold(questXp, (sum, p) => sum + p.xp);
  int get level => Rules.levelFor(xp);
  bool get dailyDone => dailyProgress >= daily.target;
  bool get weeklyDone => weeklyProgress >= weekly.target;
}

ProfileGame _profileGame(
  Profile profile,
  List<Session> sessions,
  Map<String, DayType> marks,
  Map<DateTime, DayRecord> allDays,
  DateTime now,
) {
  final active = <String>{};
  final xpByDay = <String, int>{};
  DateTime? lastActive;

  void seen(DateTime day) {
    active.add(dayKey(day));
    if (lastActive == null || day.isAfter(lastActive!)) lastActive = day;
  }

  for (final s in sessions) {
    final day = dayOf(s.startedAt), key = dayKey(day);
    var minutes = 0;
    switch (profile.tracking) {
      case Tracking.timer || Tracking.steps:
        minutes = s.elapsed(now).inMinutes;
        // Attributing a session to the day it began keeps the cap simple.
        final xp = (xpByDay[key] ?? 0) + minutes * Rules.xpPerMinute;
        xpByDay[key] = xp > Rules.dailyCap ? Rules.dailyCap : xp;
      case Tracking.checkIn:
        xpByDay[key] = Rules.checkInXp;
      case Tracking.counter:
        final goal = profile.goal;
        if (goal != null) {
          if ((s.count ?? 0) < goal) continue;
          xpByDay[key] = Rules.counterGoalXp;
        }
    }
    seen(day);
    final record = allDays[day] ??= DayRecord();
    record
      ..minutes += minutes
      ..records += 1
      ..profiles.add(profile.id);
    if (minutes > record.longest) record.longest = minutes;
  }
  for (final MapEntry(key: key, value: mark) in marks.entries) {
    if (mark != DayType.workFromHome || active.contains(key)) continue;
    final day = DateTime.parse(key);
    // Marks can be set ahead of time, but are only earned on the day.
    if (day.isAfter(now)) continue;
    xpByDay[key] = Rules.checkInXp;
    seen(day);
    (allDays[day] ??= DayRecord())
      ..records += 1
      ..profiles.add(profile.id);
  }

  int targetFor(DateTime monday) {
    var target = profile.daysPerWeek;
    for (var i = 0; i < 7; i++) {
      final mark = marks[dayKey(addDays(monday, i))];
      if (mark == DayType.leave || mark == DayType.holiday) target--;
    }
    return target < 0 ? 0 : target;
  }

  int daysIn(DateTime monday) => [
    for (var i = 0; i < 7; i++)
      if (active.contains(dayKey(addDays(monday, i)))) i,
  ].length;

  final thisWeek = mondayOf(now);
  var streak = 0, best = 0;
  if (active.isNotEmpty) {
    final first = (active.toList()..sort()).first;
    for (
      var monday = mondayOf(DateTime.parse(first));
      !monday.isAfter(thisWeek);
      monday = addDays(monday, 7)
    ) {
      final target = targetFor(monday), days = daysIn(monday);
      if (target == 0 && days == 0) continue; // A whole week off.
      if (days >= target) {
        streak++;
        if (streak > best) best = streak;
      } else if (monday != thisWeek) {
        streak = 0;
      }
    }
  }
  return ProfileGame(
    xp: xpByDay.values.fold(0, (sum, xp) => sum + xp),
    streak: streak,
    bestStreak: best,
    activeDays: active,
    weekDays: daysIn(thisWeek),
    weekTarget: targetFor(thisWeek),
    lastActive: lastActive,
  );
}
