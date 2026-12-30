import '../data/database.dart';

typedef Attendance = ({int attended, int expected, Duration worked});

/// Totals for [month] up to [today].
///
/// Leave, holidays and weekly-off days are not expected, unless the person
/// came in anyway. Work from home counts as attended. Days before the first
/// record are ignored, and today only counts once it has been attended.
Attendance attendanceFor({
  required DateTime month,
  required DateTime today,
  required int weeklyOff,
  required List<Session> sessions,
  required Map<String, DayType> marks,
}) {
  final present = {for (final s in sessions) dayKey(s.startedAt)};
  final todayKey = dayKey(today);
  final recorded = [...present, ...marks.keys]..sort();
  final first = recorded.firstOrNull ?? todayKey;

  var attended = 0, expected = 0;
  for (
    var day = DateTime(month.year, month.month);
    day.month == month.month;
    day = DateTime(day.year, day.month, day.day + 1)
  ) {
    final key = dayKey(day);
    if (key.compareTo(first) < 0) continue;
    if (key.compareTo(todayKey) > 0) break;
    final mark = marks[key];
    if (present.contains(key) || mark == DayType.workFromHome) {
      attended++;
      expected++;
    } else if (key != todayKey && mark == null && !isOnDay(weeklyOff, day)) {
      expected++;
    }
  }

  final worked = sessions
      .where(
        (s) =>
            s.startedAt.year == month.year &&
            s.startedAt.month == month.month &&
            // A forgotten check-out has no real length until it is corrected.
            (s.endedAt != null || dayKey(s.startedAt) == todayKey),
      )
      .fold(Duration.zero, (sum, s) => sum + s.elapsed(today));
  return (attended: attended, expected: expected, worked: worked);
}

/// Whether [day]'s weekday bit is set in [mask].
bool isOnDay(int mask, DateTime day) => mask & (1 << day.weekday - 1) != 0;

/// How the rest of [month] has to go to reach [target] percent. [canMiss] is
/// null when the target is out of reach, and [best] is the most still possible.
({int? canMiss, int best}) attendanceOutlook({
  required DateTime month,
  required DateTime today,
  required int weeklyOff,
  required int target,
  required List<Session> sessions,
  required Map<String, DayType> marks,
}) {
  final soFar = attendanceFor(
    month: month,
    today: today,
    weeklyOff: weeklyOff,
    sessions: sessions,
    marks: marks,
  );
  final present = {for (final s in sessions) dayKey(s.startedAt)};
  final todayKey = dayKey(today);
  var left = 0, planned = 0;
  for (
    var day = DateTime(today.year, today.month, today.day);
    day.month == month.month && day.year == month.year;
    day = DateTime(day.year, day.month, day.day + 1)
  ) {
    final key = dayKey(day), mark = marks[key];
    if (key == todayKey &&
        (present.contains(key) || mark == DayType.workFromHome)) {
      continue; // Already in the totals.
    }
    if (mark == DayType.workFromHome) {
      planned++;
    } else if (mark == null && !isOnDay(weeklyOff, day)) {
      left++;
    }
  }
  final expected = soFar.expected + planned + left;
  if (expected == 0) return (canMiss: 0, best: 100);
  final most = soFar.attended + planned + left;
  final needed = (target * expected / 100).ceil();
  return (
    canMiss: most < needed ? null : (most - needed).clamp(0, left),
    best: most * 100 ~/ expected,
  );
}
