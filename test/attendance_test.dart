import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/attendance/attendance.dart';
import 'package:levelupdaily/data/database.dart';

Session day(int d, {int hours = 8, bool open = false}) => Session(
  id: d,
  profileId: 1,
  startedAt: DateTime(2026, 6, d, 9),
  endedAt: open ? null : DateTime(2026, 6, d, 9 + hours),
  pausedSeconds: 0,
  metresEstimated: false,
);

// June 2026 starts on a Monday.
Attendance june(
  int today,
  List<Session> sessions, [
  Map<String, DayType> marks = const {},
]) => attendanceFor(
  month: DateTime(2026, 6),
  today: DateTime(2026, 6, today, 18),
  weeklyOff: saturdayAndSunday,
  sessions: sessions,
  marks: marks,
);

void main() {
  test('missed working days lower attendance, weekends do not', () {
    final a = june(8, [day(1), day(2), day(4), day(8)]);
    expect((a.attended, a.expected), (4, 6));
    expect(a.worked, const Duration(hours: 32));
  });

  test('leave and holidays are not expected, home working is attended', () {
    final a = june(
      6,
      [day(1)],
      {
        '2026-06-02': DayType.leave,
        '2026-06-03': DayType.holiday,
        '2026-06-04': DayType.workFromHome,
        '2026-06-05': DayType.weeklyOff,
      },
    );
    expect((a.attended, a.expected), (2, 2));
  });

  test('coming in on a day off never pushes attendance above 100%', () {
    final a = june(7, [for (var d = 1; d <= 6; d++) day(d)]);
    expect((a.attended, a.expected), (6, 6));
  });

  test('today and days before the first record are not counted as missed', () {
    final a = june(11, [day(10)]);
    expect((a.attended, a.expected), (1, 1));
  });

  test('two check-ins on one day are one day, with hours added', () {
    final a = june(1, [day(1, hours: 3), day(1, hours: 4)]);
    expect((a.attended, a.expected), (1, 1));
    expect(a.worked, const Duration(hours: 7));
  });

  test('a forgotten check-out counts the day but not the hours', () {
    final a = june(3, [day(2, open: true)]);
    expect(a.attended, 1);
    expect(a.worked, Duration.zero);
  });
}
