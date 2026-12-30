import '../l10n/app_localizations.dart';
import 'routine.dart';

typedef Template = ({String name, String emoji, List<Block> blocks});

List<Template> templates(AppLocalizations l10n) {
  RoutineStep timed(
    String name,
    String emoji,
    int seconds, [
    Move move = Move.still,
  ]) => RoutineStep(
    name: name,
    emoji: emoji,
    move: move,
    end: StepEnd.time,
    amount: seconds,
  );
  RoutineStep reps(String name, String emoji, int count) =>
      RoutineStep(name: name, emoji: emoji, end: StepEnd.reps, amount: count);
  return [
    (
      name: l10n.templateMorning,
      emoji: '🌅',
      blocks: [
        (
          laps: 1,
          steps: [
            RoutineStep(name: l10n.stepPreWorkout, emoji: '🥤'),
            RoutineStep(
              name: l10n.stepWalkPark,
              emoji: '🌳',
              move: Move.walk,
              end: StepEnd.distance,
              amount: 400,
            ),
            timed(l10n.stepWarmUp, '🔥', 300),
          ],
        ),
        (
          laps: 2,
          steps: [
            RoutineStep(name: l10n.stepLap, emoji: '🏃', move: Move.runWalk),
            reps(l10n.stepPushUps, '💪', 12),
            reps(l10n.stepArms, '🔄', 20),
            reps(l10n.stepDips, '🪑', 10),
          ],
        ),
        (
          laps: 1,
          steps: [
            timed(l10n.stepStretch, '🤸', 300),
            timed(l10n.stepMeditate, '🧘', 600),
            timed(l10n.stepMouthOrgan, '🎵', 900),
            RoutineStep(name: l10n.stepWalkHome, emoji: '🏠', move: Move.walk),
          ],
        ),
      ],
    ),
    (
      name: l10n.templateIntervals,
      emoji: '⚡',
      blocks: [
        (laps: 1, steps: [timed(l10n.stepWarmUpWalk, '🚶', 300, Move.walk)]),
        (
          laps: 6,
          steps: [
            timed(l10n.stepFastJog, '🏃', 60, Move.jog),
            timed(l10n.stepWalk, '🚶', 90, Move.walk),
          ],
        ),
        (laps: 1, steps: [timed(l10n.stepCoolDown, '🚶', 300, Move.walk)]),
      ],
    ),
    (
      name: l10n.templateEvening,
      emoji: '🌙',
      blocks: [
        (
          laps: 1,
          steps: [
            timed(l10n.stepTidy, '🧹', 600),
            timed(l10n.stepStretch, '🤸', 300),
            timed(l10n.stepMeditate, '🧘', 600),
            timed(l10n.stepRead, '📚', 1200),
          ],
        ),
      ],
    ),
  ];
}
