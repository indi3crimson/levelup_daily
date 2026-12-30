import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/emoji_sheet.dart';
import '../widgets/chunky_button.dart';
import '../widgets/confirm.dart';
import '../widgets/emoji.dart';
import 'routine.dart';

class CourseEditor extends StatefulWidget {
  const CourseEditor({
    super.key,
    required this.db,
    required this.routines,
    this.existing,
  });

  final AppDatabase db;
  final List<Routine> routines;
  final Course? existing;

  @override
  State<CourseEditor> createState() => _CourseEditorState();
}

class _CourseEditorState extends State<CourseEditor> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late String _emoji = widget.existing?.emoji ?? '🎯';
  late final _byId = {for (final r in widget.routines) r.id: r};
  late final List<List<int>> _weeks = switch (widget.existing) {
    null => [[]],
    final course => [
      for (final week in decodeWeeks(course.weeks))
        [
          for (final id in week)
            if (_byId.containsKey(id)) id,
        ],
    ],
  };

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final weeks = _weeks.where((w) => w.isNotEmpty).toList();
    if (weeks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).courseNeedsWorkout),
        ),
      );
      return;
    }
    await widget.db.saveCourse(
      CoursesCompanion.insert(
        id: Value.absentIfNull(widget.existing?.id),
        name: _name.text.trim(),
        emoji: _emoji,
        weeks: jsonEncode(weeks),
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  Future<void> _delete(Course course) async {
    final l10n = AppLocalizations.of(context);
    final sure = await confirm(
      context,
      title: l10n.deleteCourse,
      body: l10n.deleteCourseBody(course.name),
      action: l10n.delete,
    );
    if (!sure) return;
    await widget.db.deleteCourse(course.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existing == null ? l10n.newCourse : l10n.editCourse),
      ),
      // Pinned, because a long plan would push it far down.
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: ChunkyButton(
          label: l10n.save,
          icon: Icons.check_rounded,
          onTap: _save,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton.filledTonal(
                    tooltip: l10n.changeEmoji,
                    onPressed: () async {
                      final emoji = await showEmojiSheet(context, _emoji);
                      if (emoji != null) setState(() => _emoji = emoji);
                    },
                    icon: Emoji(_emoji, size: 30),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _name,
                      maxLength: 32,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: l10n.courseName,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? l10n.nameRequired
                          : null,
                    ),
                  ),
                ],
              ),
              for (final (w, week) in _weeks.indexed)
                _weekCard(context, w, week),
              Wrap(
                spacing: 12,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _weeks.add([])),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(l10n.addWeek),
                  ),
                  if (_weeks.isNotEmpty)
                    OutlinedButton.icon(
                      onPressed: () =>
                          setState(() => _weeks.add([..._weeks.last])),
                      icon: const Icon(Icons.copy_rounded),
                      label: Text(l10n.copyWeek),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              if (widget.existing case final existing?)
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => _delete(existing),
                  child: Text(l10n.deleteCourse),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _weekCard(BuildContext context, int w, List<int> week) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            ListTile(
              title: Text(
                l10n.weekN(w + 1),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: IconButton(
                tooltip: l10n.removeWeek,
                onPressed: () => setState(() => _weeks.removeAt(w)),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
            for (final (d, id) in week.indexed)
              ListTile(
                leading: Emoji(_byId[id]!.emoji, size: 26),
                title: Text(_byId[id]!.name),
                subtitle: Text(l10n.workoutN(d + 1)),
                trailing: IconButton(
                  tooltip: l10n.delete,
                  onPressed: () => setState(() => week.removeAt(d)),
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
            if (week.length < 7)
              PopupMenuButton<int>(
                onSelected: (id) => setState(() => week.add(id)),
                itemBuilder: (_) => [
                  for (final r in widget.routines)
                    PopupMenuItem(
                      value: r.id,
                      child: Text('${r.emoji} ${r.name}'),
                    ),
                ],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    '+ ${l10n.addWorkout}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
