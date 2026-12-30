import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/emoji_sheet.dart';
import '../widgets/chunky_button.dart';
import '../widgets/confirm.dart';
import '../widgets/emoji.dart';
import 'routine.dart';
import 'step_sheet.dart';
import 'step_text.dart';
import 'templates.dart';

/// Edits [existing], or a new routine that may begin from a [template].
class RoutineEditor extends StatefulWidget {
  const RoutineEditor({
    super.key,
    required this.db,
    required this.profiles,
    this.existing,
    this.template,
  });

  final AppDatabase db;
  final List<Profile> profiles;
  final Routine? existing;
  final Template? template;

  @override
  State<RoutineEditor> createState() => _RoutineEditorState();
}

class _RoutineEditorState extends State<RoutineEditor> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(
    text: widget.existing?.name ?? widget.template?.name,
  );
  late String _emoji = widget.existing?.emoji ?? widget.template?.emoji ?? '🔁';
  late final List<Block> _blocks = switch (widget) {
    RoutineEditor(:final existing?) => decodeBlocks(existing.blocks),
    RoutineEditor(:final template?) => [...template.blocks],
    _ => [(laps: 1, steps: const [])],
  };

  /// Office time comes from check-ins, and jogging from the moving steps.
  late final _linkable = [
    for (final p in widget.profiles)
      if (p.kind == ProfileKind.sports || p.kind == ProfileKind.custom) p,
  ];

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _setBlock(int index, {int? laps, List<RoutineStep>? steps}) =>
      setState(() {
        final old = _blocks[index];
        _blocks[index] = (laps: laps ?? old.laps, steps: steps ?? old.steps);
      });

  Future<void> _editStep(int block, int? index) async {
    final steps = _blocks[block].steps;
    final step = await showStepSheet(
      context,
      index == null ? null : steps[index],
      _linkable,
    );
    if (step == null) return;
    _setBlock(
      block,
      steps: index == null ? [...steps, step] : ([...steps]..[index] = step),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final blocks = _blocks.where((b) => b.steps.isNotEmpty).toList();
    if (blocks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).needSteps)),
      );
      return;
    }
    await widget.db.saveRoutine(
      RoutinesCompanion.insert(
        id: Value.absentIfNull(widget.existing?.id),
        name: _name.text.trim(),
        emoji: _emoji,
        blocks: encodeBlocks(blocks),
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  Future<void> _delete(Routine routine) async {
    final l10n = AppLocalizations.of(context);
    final sure = await confirm(
      context,
      title: l10n.deleteRoutine,
      body: l10n.deleteRoutineBody(routine.name),
      action: l10n.delete,
    );
    if (!sure) return;
    await widget.db.deleteRoutine(routine.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existing == null ? l10n.newRoutine : l10n.editRoutine,
        ),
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
                        labelText: l10n.routineName,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? l10n.nameRequired
                          : null,
                    ),
                  ),
                ],
              ),
              for (final (index, block) in _blocks.indexed)
                _blockCard(context, index, block),
              Wrap(
                spacing: 12,
                children: [
                  OutlinedButton.icon(
                    onPressed: () =>
                        setState(() => _blocks.add((laps: 2, steps: const []))),
                    icon: const Icon(Icons.repeat_rounded),
                    label: Text(l10n.addLaps),
                  ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        setState(() => _blocks.add((laps: 1, steps: const []))),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(l10n.addSteps),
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
                  child: Text(l10n.deleteRoutine),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _blockCard(BuildContext context, int index, Block block) {
    final l10n = AppLocalizations.of(context);
    void swap(int other) => setState(() {
      final moved = _blocks[index];
      _blocks[index] = _blocks[other];
      _blocks[other] = moved;
    });
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    block.laps == 1
                        ? l10n.onceBlock
                        : l10n.lapsBlock(block.laps),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: l10n.fewerLaps,
                  onPressed: block.laps == 1
                      ? null
                      : () => _setBlock(index, laps: block.laps - 1),
                  icon: const Icon(Icons.remove_rounded),
                ),
                IconButton(
                  tooltip: l10n.moreLaps,
                  onPressed: block.laps == 50
                      ? null
                      : () => _setBlock(index, laps: block.laps + 1),
                  icon: const Icon(Icons.add_rounded),
                ),
                PopupMenuButton<VoidCallback>(
                  onSelected: (action) => action(),
                  itemBuilder: (_) => [
                    if (index > 0)
                      PopupMenuItem(
                        value: () => swap(index - 1),
                        child: Text(l10n.moveUp),
                      ),
                    if (index < _blocks.length - 1)
                      PopupMenuItem(
                        value: () => swap(index + 1),
                        child: Text(l10n.moveDown),
                      ),
                    PopupMenuItem(
                      value: () => setState(() => _blocks.removeAt(index)),
                      child: Text(l10n.removeBlock),
                    ),
                  ],
                ),
              ],
            ),
            ReorderableListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              onReorderItem: (from, to) {
                final steps = [...block.steps];
                steps.insert(to, steps.removeAt(from));
                _setBlock(index, steps: steps);
              },
              children: [
                for (final (i, step) in block.steps.indexed)
                  ListTile(
                    key: ObjectKey(step),
                    leading: Emoji(step.emoji, size: 26),
                    title: Text(step.name),
                    subtitle: Text(endText(step, l10n)),
                    onTap: () => _editStep(index, i),
                    trailing: IconButton(
                      tooltip: l10n.removeStep,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => _setBlock(
                        index,
                        steps: [...block.steps]..removeAt(i),
                      ),
                    ),
                  ),
              ],
            ),
            TextButton.icon(
              onPressed: () => _editStep(index, null),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addStep),
            ),
          ],
        ),
      ),
    );
  }
}
