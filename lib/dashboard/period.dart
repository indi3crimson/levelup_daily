import '../data/database.dart';
import '../game/rules.dart';

enum Span { week, month, year }

/// A stretch of time split into the bars of a chart.
class Period {
  Period(this.span, DateTime day)
    : start = switch (span) {
        Span.week => mondayOf(day),
        Span.month => DateTime(day.year, day.month),
        Span.year => DateTime(day.year),
      };

  final Span span;
  final DateTime start;

  DateTime get end => switch (span) {
    Span.week => addDays(start, 7),
    Span.month => DateTime(start.year, start.month + 1),
    Span.year => DateTime(start.year + 1),
  };

  Period move(int steps) => Period(span, switch (span) {
    Span.week => addDays(start, 7 * steps),
    Span.month => DateTime(start.year, start.month + steps),
    Span.year => DateTime(start.year + steps),
  });

  bool contains(DateTime at) => !at.isBefore(start) && at.isBefore(end);

  /// The first day of each bar.
  List<DateTime> get bars => [
    if (span == Span.year)
      for (var m = 1; m <= 12; m++) DateTime(start.year, m)
    else
      for (var day = start; day.isBefore(end); day = addDays(day, 1)) day,
  ];

  int barOf(DateTime at) =>
      span == Span.year ? at.month - 1 : dayNumber(at) - dayNumber(start);

  /// Adds up [value] for each bar.
  List<double> totals(
    Iterable<Session> sessions,
    double Function(Session) value,
  ) {
    final result = List.filled(bars.length, 0.0);
    for (final s in sessions) {
      if (contains(s.startedAt)) result[barOf(s.startedAt)] += value(s);
    }
    return result;
  }
}
