import 'dart:convert';

/// How a step moves you. Everything but [still] is recorded as jogging.
enum Move { still, walk, jog, runWalk }

/// What ends a step. Tapping Next always works too.
enum StepEnd { tap, time, distance, reps }

class RoutineStep {
  const RoutineStep({
    required this.name,
    required this.emoji,
    this.move = Move.still,
    this.end = StepEnd.tap,
    this.amount = 0,
    this.profileId,
    this.lap = 1,
    this.laps = 1,
  });

  factory RoutineStep.fromJson(Map<String, dynamic> json) => RoutineStep(
    name: json['name'] as String,
    emoji: json['emoji'] as String,
    move: Move.values.byName(json['move'] as String),
    end: StepEnd.values.byName(json['end'] as String),
    amount: json['amount'] as int,
    profileId: json['profileId'] as int?,
    lap: json['lap'] as int? ?? 1,
    laps: json['laps'] as int? ?? 1,
  );

  final String name;
  final String emoji;
  final Move move;
  final StepEnd end;

  /// Seconds, metres or repetitions, depending on [end].
  final int amount;

  /// The profile this step counts towards. Moving steps ignore it.
  final int? profileId;
  final int lap;
  final int laps;

  bool get moves => move != Move.still;

  RoutineStep onLap(int lap, int laps) => RoutineStep(
    name: name,
    emoji: emoji,
    move: move,
    end: end,
    amount: amount,
    profileId: profileId,
    lap: lap,
    laps: laps,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'emoji': emoji,
    'move': move.name,
    'end': end.name,
    'amount': amount,
    if (profileId != null) 'profileId': profileId,
    if (laps > 1) ...{'lap': lap, 'laps': laps},
  };
}

/// Steps done in order, [laps] times over.
typedef Block = ({int laps, List<RoutineStep> steps});

List<RoutineStep> flatten(List<Block> blocks) => [
  for (final block in blocks)
    for (var lap = 1; lap <= block.laps; lap++)
      for (final step in block.steps) step.onLap(lap, block.laps),
];

String encodeSteps(List<RoutineStep> steps) => jsonEncode(steps);

List<RoutineStep> decodeSteps(String json) => [
  for (final step in jsonDecode(json) as List)
    RoutineStep.fromJson(step as Map<String, dynamic>),
];

String encodeBlocks(List<Block> blocks) => jsonEncode([
  for (final block in blocks) {'laps': block.laps, 'steps': block.steps},
]);

List<Block> decodeBlocks(String json) => [
  for (final block in jsonDecode(json) as List)
    (
      laps: (block as Map<String, dynamic>)['laps'] as int,
      steps: [
        for (final step in block['steps'] as List)
          RoutineStep.fromJson(step as Map<String, dynamic>),
      ],
    ),
];

/// One finished step of a run. [seconds] leaves out pauses.
typedef LogEntry = ({
  RoutineStep step,
  DateTime start,
  DateTime end,
  int seconds,
  int jogSeconds,
  int metres,
});

String encodeLog(List<LogEntry> log) => jsonEncode([
  for (final entry in log)
    {
      'step': entry.step,
      'start': entry.start.millisecondsSinceEpoch,
      'end': entry.end.millisecondsSinceEpoch,
      'seconds': entry.seconds,
      'jogSeconds': entry.jogSeconds,
      'metres': entry.metres,
    },
]);

List<LogEntry> decodeLog(String json) => [
  for (final entry in (jsonDecode(json) as List).cast<Map<String, dynamic>>())
    (
      step: RoutineStep.fromJson(entry['step'] as Map<String, dynamic>),
      start: DateTime.fromMillisecondsSinceEpoch(entry['start'] as int),
      end: DateTime.fromMillisecondsSinceEpoch(entry['end'] as int),
      seconds: entry['seconds'] as int,
      jogSeconds: entry['jogSeconds'] as int,
      metres: entry['metres'] as int,
    ),
];

String customCourseKey(int id) => 'custom:$id';

List<List<int>> decodeWeeks(String json) => [
  for (final week in jsonDecode(json) as List) (week as List).cast<int>(),
];
