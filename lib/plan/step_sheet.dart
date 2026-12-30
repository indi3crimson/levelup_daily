import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/emoji_sheet.dart';
import '../profiles/profile_look.dart';
import '../widgets/chunky_button.dart';
import '../widgets/emoji.dart';
import 'courses.dart' show minutesText;
import 'routine.dart';

/// Returns null when closed without saving. [profiles] are the ones a step
/// may count towards.
Future<RoutineStep?> showStepSheet(
  BuildContext context,
  RoutineStep? step,
  List<Profile> profiles,
) => showModalBottomSheet<RoutineStep>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _StepSheet(step, profiles),
);

class _StepSheet extends StatefulWidget {
  const _StepSheet(this.step, this.profiles);

  final RoutineStep? step;
  final List<Profile> profiles;

  @override
  State<_StepSheet> createState() => _StepSheetState();
}

class _StepSheetState extends State<_StepSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.step?.name);
  late final _amount = TextEditingController(
    text: switch (widget.step) {
      null => '5',
      RoutineStep(end: StepEnd.tap) => '',
      RoutineStep(end: StepEnd.time, :final amount) => minutesText(amount),
      RoutineStep(:final amount) => '$amount',
    },
  );
  late String _emoji = widget.step?.emoji ?? '💪';
  late Move _move = widget.step?.move ?? Move.still;
  late StepEnd _end = widget.step?.end ?? StepEnd.time;
  late int? _profileId = widget.step?.profileId;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  /// In seconds, metres or repetitions. Null when it is not a usable number.
  int? _parsed(String? text) {
    final number = double.tryParse((text ?? '').trim().replaceAll(',', '.'));
    if (number == null || number.isNaN || number > 100000) return null;
    final amount = (_end == StepEnd.time ? number * 60 : number).round();
    return amount < 1 ? null : amount;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      RoutineStep(
        name: _name.text.trim(),
        emoji: _emoji,
        move: _move,
        end: _end,
        amount: _end == StepEnd.tap ? 0 : _parsed(_amount.text)!,
        profileId: _move == Move.still ? _profileId : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final linked = widget.profiles.any((p) => p.id == _profileId);
    // Without moving there is no distance to measure.
    final ends = [
      (StepEnd.tap, l10n.endTap),
      (StepEnd.time, l10n.endTime),
      if (_move != Move.still) (StepEnd.distance, l10n.endDistance),
      if (_move == Move.still) (StepEnd.reps, l10n.endReps),
    ];
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      labelText: l10n.stepName,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? l10n.stepNameRequired
                        : null,
                  ),
                ),
              ],
            ),
            Text(l10n.howYouMove, style: text.titleMedium),
            Wrap(
              spacing: 8,
              children: [
                for (final (move, label) in [
                  (Move.still, l10n.moveStill),
                  (Move.walk, l10n.moveWalk),
                  (Move.jog, l10n.moveJog),
                  (Move.runWalk, l10n.moveRunWalk),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: move == _move,
                    onSelected: (_) => setState(() {
                      _move = move;
                      final unusable = move == Move.still
                          ? StepEnd.distance
                          : StepEnd.reps;
                      if (_end == unusable) _end = StepEnd.tap;
                    }),
                  ),
              ],
            ),
            if (_move != Move.still)
              Text(_move == Move.runWalk ? l10n.runWalkHint : l10n.moveHint),
            const SizedBox(height: 16),
            Text(l10n.stepEnds, style: text.titleMedium),
            Wrap(
              spacing: 8,
              children: [
                for (final (end, label) in ends)
                  ChoiceChip(
                    label: Text(label),
                    selected: end == _end,
                    onSelected: (_) => setState(() => _end = end),
                  ),
              ],
            ),
            if (_end != StepEnd.tap) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _amount,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: _end == StepEnd.time,
                ),
                decoration: InputDecoration(
                  labelText: switch (_end) {
                    StepEnd.time => l10n.amountMinutes,
                    StepEnd.distance => l10n.amountMetres,
                    _ => l10n.amountReps,
                  },
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                    _parsed(v) == null ? l10n.amountInvalid : null,
              ),
            ],
            if (_move == Move.still && widget.profiles.isNotEmpty) ...[
              const SizedBox(height: 16),
              DropdownButtonFormField<int?>(
                initialValue: linked ? _profileId : null,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.countsTowards,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(child: Text(l10n.countsNowhere)),
                  for (final p in widget.profiles)
                    DropdownMenuItem(
                      value: p.id,
                      child: Text('${p.face} ${p.label(l10n)}'),
                    ),
                ],
                onChanged: (id) => _profileId = id,
              ),
            ],
            const SizedBox(height: 20),
            ChunkyButton(
              label: l10n.done,
              icon: Icons.check_rounded,
              onTap: _save,
            ),
          ],
        ),
      ),
    );
  }
}
