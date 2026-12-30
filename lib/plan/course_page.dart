import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/chunky_button.dart';
import '../widgets/confirm.dart';
import '../widgets/emoji.dart';
import 'courses.dart';
import 'run_controller.dart';
import 'run_launcher.dart';
import 'step_text.dart';

class CoursePage extends StatelessWidget {
  const CoursePage({
    super.key,
    required this.db,
    required this.runs,
    required this.course,
  });

  final AppDatabase db;
  final RunController runs;
  final CoursePlan course;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(course.title)),
    body: SafeArea(
      child: StreamBuilder(
        stream: db.watchEnrolment(course.key),
        builder: (context, snapshot) =>
            snapshot.connectionState == ConnectionState.waiting
            ? const SizedBox.shrink()
            : _body(context, snapshot.data?.nextDay),
      ),
    ),
  );

  Widget _body(BuildContext context, int? next) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final workouts = course.workouts;
    final finished = next != null && next >= workouts.length;
    final current = next == null || finished ? null : course.placeOf(next);
    void start(int index) => launchRun(
      context,
      runs,
      title: '${course.title} · ${workouts[index].title}',
      emoji: course.emoji,
      blocks: workouts[index].blocks,
      courseKey: course.key,
      courseDay: index,
    );
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(child: Emoji(course.emoji, size: 72)),
        if (course.about case final about?)
          Text(about, textAlign: TextAlign.center, style: text.bodyLarge),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l10n.courseSafety),
          ),
        ),
        const SizedBox(height: 16),
        if (next == null)
          ChunkyButton(
            label: l10n.startCourse,
            icon: Icons.flag_rounded,
            onTap: () => db.setCourseDay(course.key, 0),
          )
        else if (current == null)
          Text(
            l10n.courseFinished,
            textAlign: TextAlign.center,
            style: text.headlineMedium,
          )
        else ...[
          Text(
            l10n.courseProgress(current.week, current.day),
            textAlign: TextAlign.center,
            style: text.titleLarge,
          ),
          Text(workouts[next].title, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          ChunkyButton(
            label: l10n.startWorkout,
            icon: Icons.play_arrow_rounded,
            onTap: () => start(next),
          ),
        ],
        const SizedBox(height: 16),
        for (final (w, week) in course.weeks.indexed)
          Card(
            child: ExpansionTile(
              key: ValueKey((w, current?.week == w + 1)),
              initiallyExpanded: current?.week == w + 1,
              shape: const Border(),
              title: Text(l10n.weekN(w + 1)),
              children: [
                for (final (d, workout) in week.indexed)
                  ListTile(
                    leading: Icon(
                      next != null && course.firstOf(w) + d < next
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                    ),
                    title: Text(workout.title),
                    subtitle: Text(routineSummary(workout.blocks, l10n)),
                  ),
                if (next != null)
                  TextButton(
                    onPressed: () =>
                        db.setCourseDay(course.key, course.firstOf(w)),
                    child: Text(l10n.jumpHere),
                  ),
              ],
            ),
          ),
        if (next != null)
          TextButton(
            onPressed: () async {
              final sure = await confirm(
                context,
                title: l10n.leaveCourse,
                body: l10n.leaveCourseBody,
                action: l10n.leaveCourse,
              );
              if (sure) await db.leaveCourse(course.key);
            },
            child: Text(l10n.leaveCourse),
          ),
      ],
    );
  }
}
