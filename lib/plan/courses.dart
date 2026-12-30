import '../data/database.dart';
import '../l10n/app_localizations.dart';
import 'routine.dart';

typedef Workout = ({String title, List<Block> blocks});

class CoursePlan {
  const CoursePlan({
    required this.key,
    required this.title,
    required this.emoji,
    required this.weeks,
    this.about,
    this.custom,
  });

  final String key;
  final String title;
  final String emoji;
  final String? about;
  final List<List<Workout>> weeks;

  /// The stored row when the person built this course.
  final Course? custom;

  List<Workout> get workouts => [for (final week in weeks) ...week];

  /// Week and workout, both from 1, of the workout with this [index].
  ({int week, int day}) placeOf(int index) {
    var left = index;
    for (final (i, week) in weeks.indexed) {
      if (left < week.length) return (week: i + 1, day: left + 1);
      left -= week.length;
    }
    return (week: weeks.length, day: weeks.last.length);
  }

  int firstOf(int week) => weeks.take(week).fold(0, (sum, w) => sum + w.length);
}

/// Shows 1.5 as "1.5" and 2.0 as "2".
String minutesText(num seconds) {
  final minutes = seconds / 60;
  return minutes == minutes.roundToDouble()
      ? '${minutes.round()}'
      : minutes.toStringAsFixed(1);
}

List<CoursePlan> builtInCourses(AppLocalizations l10n) {
  Block once(RoutineStep step) => (laps: 1, steps: [step]);
  RoutineStep walk(String name, int seconds) => RoutineStep(
    name: name,
    emoji: '🚶',
    move: Move.walk,
    end: StepEnd.time,
    amount: seconds,
  );
  Workout wrap(String title, Block main) => (
    title: title,
    blocks: [
      once(walk(l10n.stepWarmUpWalk, 300)),
      main,
      once(walk(l10n.stepCoolDown, 300)),
    ],
  );
  Workout intervals(int reps, double jog, double rest) => wrap(
    l10n.workoutIntervals(reps, minutesText(jog * 60), minutesText(rest * 60)),
    (
      laps: reps,
      steps: [
        RoutineStep(
          name: l10n.stepJog,
          emoji: '🏃',
          move: Move.jog,
          end: StepEnd.time,
          amount: (jog * 60).round(),
        ),
        walk(l10n.stepWalk, (rest * 60).round()),
      ],
    ),
  );
  Workout steady(int minutes) => wrap(
    l10n.workoutSteady('$minutes'),
    once(
      RoutineStep(
        name: l10n.stepJog,
        emoji: '🏃',
        move: Move.jog,
        end: StepEnd.time,
        amount: minutes * 60,
      ),
    ),
  );
  Workout distance(double km) => wrap(
    l10n.workoutDistance(minutesText(km * 60)),
    once(
      RoutineStep(
        name: l10n.stepJog,
        emoji: '🏃',
        move: Move.jog,
        end: StepEnd.distance,
        amount: (km * 1000).round(),
      ),
    ),
  );

  return [
    CoursePlan(
      key: 'start_running',
      title: l10n.courseStartRunning,
      emoji: '🐣',
      about: l10n.courseStartRunningAbout,
      weeks: [
        [for (var i = 0; i < 3; i++) intervals(8, 1, 2)],
        [for (var i = 0; i < 3; i++) intervals(7, 1.5, 2)],
        [intervals(7, 2, 2), intervals(7, 2, 2), intervals(6, 3, 2)],
        [intervals(6, 3, 2), intervals(5, 4, 2), intervals(5, 4, 2)],
        [intervals(4, 5, 2), intervals(4, 5, 2), intervals(4, 6, 2)],
        [intervals(3, 8, 2), intervals(3, 8, 2), intervals(3, 9, 2)],
        [intervals(2, 12, 2), intervals(2, 13, 2), steady(20)],
        [intervals(2, 14, 1), steady(25), steady(30)],
      ],
    ),
    CoursePlan(
      key: 'first_5k',
      title: l10n.course5k,
      emoji: '🎽',
      about: l10n.course5kAbout,
      weeks: [
        [steady(15), intervals(4, 2, 2), distance(2.5)],
        [steady(18), intervals(5, 2, 2), distance(3)],
        [steady(20), intervals(5, 3, 2), distance(3.5)],
        // Every fourth week is easier, to recover.
        [steady(15), intervals(4, 2, 2), distance(3)],
        [steady(20), intervals(5, 3, 2), distance(3.5)],
        [steady(22), intervals(6, 3, 2), distance(4)],
        [steady(25), intervals(5, 4, 2), distance(4.5)],
        [steady(20), intervals(4, 2, 2), distance(5)],
      ],
    ),
    CoursePlan(
      key: 'build_10k',
      title: l10n.course10k,
      emoji: '🏔️',
      about: l10n.course10kAbout,
      weeks: [
        [steady(25), intervals(5, 3, 2), distance(5)],
        [steady(25), intervals(6, 3, 2), distance(5.5)],
        [steady(30), intervals(5, 4, 2), distance(6)],
        [steady(25), intervals(4, 3, 2), distance(5)],
        [steady(30), intervals(6, 4, 2), distance(6.5)],
        [steady(35), intervals(5, 5, 2), distance(7.5)],
        [steady(35), intervals(6, 5, 2), distance(8.5)],
        [steady(30), intervals(4, 4, 2), distance(6.5)],
        [steady(35), intervals(5, 6, 2), distance(9)],
        [steady(25), intervals(4, 3, 2), distance(10)],
      ],
    ),
  ];
}

/// Deleted routines simply drop out of the course.
CoursePlan customCourse(Course course, List<Routine> routines) {
  final byId = {for (final r in routines) r.id: r};
  return CoursePlan(
    key: customCourseKey(course.id),
    title: course.name,
    emoji: course.emoji,
    custom: course,
    weeks: [
      for (final week in decodeWeeks(course.weeks))
        if ([for (final id in week) ?byId[id]] case final found
            when found.isNotEmpty)
          [
            for (final r in found)
              (title: r.name, blocks: decodeBlocks(r.blocks)),
          ],
    ],
  );
}
