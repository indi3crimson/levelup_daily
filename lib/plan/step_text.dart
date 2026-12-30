import '../l10n/app_localizations.dart';
import 'courses.dart' show minutesText;
import 'routine.dart';

String endText(RoutineStep step, AppLocalizations l10n) => switch (step.end) {
  StepEnd.tap => l10n.untilTap,
  StepEnd.time => l10n.minutesShort(minutesText(step.amount)),
  StepEnd.distance => l10n.metresShort(step.amount),
  StepEnd.reps => l10n.repsShort(step.amount),
};

/// A rough length for lists, or just the step count when nothing is timed.
String routineSummary(List<Block> blocks, AppLocalizations l10n) {
  final steps = flatten(blocks);
  final seconds = steps.fold(
    0,
    (sum, s) =>
        sum +
        switch (s.end) {
          StepEnd.time => s.amount,
          // Unhurried walking or jogging speed.
          StepEnd.distance =>
            (s.amount / (s.move == Move.jog ? 2.2 : 1.3)).round(),
          StepEnd.reps => s.amount * 3,
          StepEnd.tap => 0,
        },
  );
  return seconds < 60
      ? l10n.routineSteps(steps.length)
      : l10n.routineSummary(steps.length, (seconds / 60).round());
}
