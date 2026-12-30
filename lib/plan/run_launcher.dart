import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import 'routine.dart';
import 'run_controller.dart';
import 'run_page.dart';

void openRun(BuildContext context, RunController runs) =>
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => RunPage(runs: runs)));

Future<void> launchRun(
  BuildContext context,
  RunController runs, {
  required String title,
  required String emoji,
  required List<Block> blocks,
  int? routineId,
  String? courseKey,
  int? courseDay,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  try {
    await runs.start(
      title: title,
      emoji: emoji,
      steps: flatten(blocks),
      routineId: routineId,
      courseKey: courseKey,
      courseDay: courseDay,
    );
    if (context.mounted) openRun(context, runs);
  } on RoutineRunning {
    messenger.showSnackBar(SnackBar(content: Text(l10n.routineRunning)));
  } on SessionConflict catch (e) {
    final all = (await runs.db.watchProfiles().first).all;
    final other = all.firstWhere((p) => p.id == e.running.profileId);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.alreadyRunning(other.label(l10n)))),
    );
  }
}
