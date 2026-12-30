import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../settings/settings_scope.dart';
import '../widgets/chunky_button.dart';
import '../widgets/confirm.dart';
import '../widgets/sheet.dart';
import 'motion_tracker.dart';

Future<void> showFinishSheet(
  BuildContext context,
  AppDatabase db,
  Profile profile,
  Session session,
) => showAppSheet(
  context,
  (_) => _FinishSheet(db, profile, session, DateTime.now()),
);

class _FinishSheet extends StatefulWidget {
  const _FinishSheet(this.db, this.profile, this.session, this.finishedAt);

  final AppDatabase db;
  final Profile profile;
  final Session session;

  /// When Finish was tapped, so time spent on this sheet is not counted.
  final DateTime finishedAt;

  @override
  State<_FinishSheet> createState() => _FinishSheetState();
}

class _FinishSheetState extends State<_FinishSheet> {
  final _ours = TextEditingController();
  final _theirs = TextEditingController();
  MatchResult? _result;
  bool _scoreError = false;

  @override
  void dispose() {
    _ours.dispose();
    _theirs.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final ours = int.tryParse(_ours.text), theirs = int.tryParse(_theirs.text);
    if ((ours == null) != (theirs == null)) {
      setState(() => _scoreError = true);
      return;
    }
    // A chosen result wins, because in some sports the lower score is better.
    final fromScore = ours == null || theirs == null
        ? null
        : switch (ours.compareTo(theirs)) {
            0 => MatchResult.draw,
            > 0 => MatchResult.win,
            _ => MatchResult.loss,
          };
    final settings = SettingsScope.of(context);
    final id = widget.session.id;
    final motion = widget.profile.wantsMotion;
    if (motion) await MotionTracker.stop();
    await widget.db.finishSession(
      widget.session,
      widget.finishedAt,
      result: _result ?? fromScore,
      ourScore: ours,
      theirScore: theirs,
      motion: motion
          ? await MotionTracker.read(
              widget.profile,
              id,
              stride: settings.strideMetres,
              until: widget.finishedAt,
            )
          : null,
      autoPause: settings.autoPause,
    );
    // Only once the session is safely stored.
    if (motion) await MotionTracker.deleteLog(id);
    if (mounted) Navigator.pop(context);
  }

  Future<void> _discard() async {
    final l10n = AppLocalizations.of(context);
    final sure = await confirm(
      context,
      title: l10n.discardSession,
      body: l10n.discardSessionBody,
      action: l10n.discardRoutine,
    );
    if (!sure) return;
    final id = widget.session.id;
    if (widget.profile.wantsMotion) {
      await MotionTracker.stop();
      await MotionTracker.deleteLog(id);
    }
    await widget.db.deleteSession(id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.finishTitle, style: text.titleLarge),
          const SizedBox(height: 16),
          if (widget.session.sport != null) ...[
            Text(l10n.howDidItGo, style: text.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final (result, label) in [
                  (MatchResult.win, l10n.win),
                  (MatchResult.draw, l10n.draw),
                  (MatchResult.loss, l10n.loss),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: _result == result,
                    onSelected: (on) =>
                        setState(() => _result = on ? result : null),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _score(_ours, l10n.yourScore)),
                const SizedBox(width: 12),
                Expanded(child: _score(_theirs, l10n.theirScore)),
              ],
            ),
            if (_scoreError)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.scorePair,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const SizedBox(height: 16),
          ],
          ChunkyButton(
            label: l10n.saveSession,
            icon: Icons.check_rounded,
            onTap: _save,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.keepGoing),
          ),
          const SizedBox(height: 8),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: _discard,
            child: Text(l10n.discardSession),
          ),
        ],
      ),
    );
  }

  Widget _score(TextEditingController controller, String label) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(4),
    ],
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
  );
}
