import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/emoji.dart';
import '../widgets/watch.dart';
import 'course_editor.dart';
import 'course_page.dart';
import 'courses.dart';
import 'routine.dart';
import 'routine_editor.dart';
import 'run_controller.dart';
import 'run_launcher.dart';
import 'step_text.dart';
import 'templates.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({
    super.key,
    required this.db,
    required this.runs,
    required this.profiles,
    required this.progress,
  });

  final AppDatabase db;
  final RunController runs;
  final List<Profile> profiles;
  final List<Enrolment> progress;

  void _push(BuildContext context, Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  Future<void> _newRoutine(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final choice = await showModalBottomSheet<(Template?,)>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                l10n.startFrom,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ListTile(
              leading: const Emoji('✏️', size: 26),
              title: Text(l10n.blankRoutine),
              onTap: () => Navigator.pop(context, (null,)),
            ),
            for (final template in templates(l10n))
              ListTile(
                leading: Emoji(template.emoji, size: 26),
                title: Text(template.name),
                subtitle: Text(routineSummary(template.blocks, l10n)),
                onTap: () => Navigator.pop(context, (template,)),
              ),
          ],
        ),
      ),
    );
    if (choice == null || !context.mounted) return;
    _push(
      context,
      RoutineEditor(db: db, profiles: profiles, template: choice.$1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabPlan)),
      body: Watch(
        key: const ValueKey('routines'),
        stream: db.watchRoutines,
        builder: (context, routines) => Watch(
          key: const ValueKey('courses'),
          stream: db.watchCourses,
          builder: (context, custom) => ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _title(context, l10n.routines),
              if (routines.isEmpty) Text(l10n.routinesEmpty),
              for (final routine in routines) _routine(context, routine),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _newRoutine(context),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.newRoutine),
              ),
              const SizedBox(height: 20),
              _title(context, l10n.courses),
              for (final course in [
                ...builtInCourses(l10n),
                for (final c in custom) customCourse(c, routines),
              ])
                _course(context, course, routines),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => routines.isEmpty
                    ? ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.courseNeedsRoutines)),
                      )
                    : _push(context, CourseEditor(db: db, routines: routines)),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.newCourse),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _title(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: Theme.of(context).textTheme.titleLarge),
  );

  Widget _routine(BuildContext context, Routine routine) {
    final l10n = AppLocalizations.of(context);
    final blocks = decodeBlocks(routine.blocks);
    return Card(
      child: ListTile(
        leading: Emoji(routine.emoji, size: 32),
        title: Text(routine.name),
        subtitle: Text(routineSummary(blocks, l10n)),
        onTap: () => _push(
          context,
          RoutineEditor(db: db, profiles: profiles, existing: routine),
        ),
        trailing: IconButton.filled(
          tooltip: '${l10n.start} ${routine.name}',
          icon: const Icon(Icons.play_arrow_rounded),
          onPressed: () => launchRun(
            context,
            runs,
            title: routine.name,
            emoji: routine.emoji,
            blocks: blocks,
            routineId: routine.id,
          ),
        ),
      ),
    );
  }

  Widget _course(
    BuildContext context,
    CoursePlan course,
    List<Routine> routines,
  ) {
    final l10n = AppLocalizations.of(context);
    final next = progress
        .where((p) => p.courseKey == course.key)
        .firstOrNull
        ?.nextDay;
    final total = course.workouts.length;
    void edit() => _push(
      context,
      CourseEditor(db: db, routines: routines, existing: course.custom),
    );
    return Card(
      child: ListTile(
        leading: Emoji(course.emoji, size: 32),
        title: Text(course.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              next == null
                  ? l10n.courseLength(course.weeks.length, total)
                  : next >= total
                  ? l10n.courseFinished
                  : l10n.courseProgress(
                      course.placeOf(next).week,
                      course.placeOf(next).day,
                    ),
            ),
            if (next != null && total > 0)
              LinearProgressIndicator(
                value: (next / total).clamp(0, 1).toDouble(),
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
          ],
        ),
        // Without workouts, because its routines were deleted, only editing helps.
        onTap: total == 0
            ? edit
            : () => _push(
                context,
                CoursePage(db: db, runs: runs, course: course),
              ),
        trailing: course.custom == null
            ? null
            : IconButton(
                tooltip: l10n.editCourse,
                icon: const Icon(Icons.edit_rounded),
                onPressed: edit,
              ),
      ),
    );
  }
}
