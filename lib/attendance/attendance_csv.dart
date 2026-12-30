import '../data/database.dart';
import '../l10n/app_localizations.dart';
import 'attendance.dart';

/// One line per check-in, or per day without one, up to [today].
String attendanceCsv({
  required DateTime month,
  required DateTime today,
  required int weeklyOff,
  required List<Session> sessions,
  required Map<String, DayType> marks,
  required AppLocalizations l10n,
}) {
  String two(int n) => n.toString().padLeft(2, '0');
  String time(DateTime at) => '${two(at.hour)}:${two(at.minute)}';
  final lines = [
    [l10n.csvDate, l10n.csvStatus, l10n.csvIn, l10n.csvOut, l10n.csvHours],
  ];
  final todayKey = dayKey(today);
  for (
    var day = DateTime(month.year, month.month);
    day.month == month.month;
    day = DateTime(day.year, day.month, day.day + 1)
  ) {
    final key = dayKey(day), mark = marks[key];
    if (key.compareTo(todayKey) > 0) break;
    final visits = sessions.where((s) => dayKey(s.startedAt) == key).toList()
      ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    for (final s in visits) {
      lines.add([
        key,
        l10n.dayPresent,
        time(s.startedAt),
        if (s.endedAt case final end?) ...[
          time(end),
          (s.elapsed(end).inMinutes / 60).toStringAsFixed(2),
        ] else ...[
          '',
          '',
        ],
      ]);
    }
    if (visits.isNotEmpty) continue;
    final status = switch (mark) {
      DayType.leave => l10n.dayLeave,
      DayType.holiday => l10n.dayHoliday,
      DayType.workFromHome => l10n.dayWorkFromHome,
      DayType.weeklyOff => l10n.dayWeeklyOff,
      null when isOnDay(weeklyOff, day) => l10n.dayWeeklyOff,
      null => l10n.csvAbsent,
    };
    lines.add([key, status, '', '', '']);
  }
  // None of these values can contain a comma or a quote.
  return '${lines.map((line) => line.join(',')).join('\r\n')}\r\n';
}
