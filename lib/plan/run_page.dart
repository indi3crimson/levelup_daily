import 'package:flutter/material.dart';

import '../device/device.dart';
import '../l10n/app_localizations.dart';
import '../settings/settings_scope.dart';
import '../widgets/chunky_button.dart';
import '../widgets/confirm.dart';
import '../widgets/emoji.dart';
import '../widgets/ticking.dart';
import 'routine.dart';
import 'run_controller.dart';
import 'step_text.dart';

/// Guides one routine or course workout. Closing it does not stop the run.
class RunPage extends StatefulWidget {
  const RunPage({super.key, required this.runs});

  final RunController runs;

  @override
  State<RunPage> createState() => _RunPageState();
}

class _RunPageState extends State<RunPage> {
  RunController get runs => widget.runs;

  @override
  void initState() {
    super.initState();
    Device.keepScreenOn(true);
  }

  @override
  void dispose() {
    Device.keepScreenOn(false);
    super.dispose();
  }

  Future<void> _save() async {
    await runs.finish();
    if (mounted) Navigator.pop(context);
  }

  Future<void> _discard() async {
    final l10n = AppLocalizations.of(context);
    final sure = await confirm(
      context,
      title: l10n.discardRoutine,
      body: l10n.discardRoutineBody,
      action: l10n.discardRoutine,
    );
    if (!sure) return;
    await runs.discard();
    if (mounted) Navigator.pop(context);
  }

  Future<void> _end() async {
    final l10n = AppLocalizations.of(context);
    final save = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.endRoutine),
        content: Text(l10n.endRoutineBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.keepGoing),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.discardRoutine),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (save == null || !mounted) return;
    await (save ? _save() : _discard());
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: runs,
    builder: (context, _) {
      final run = runs.run;
      if (run == null) return const Scaffold();
      return Scaffold(
        appBar: AppBar(
          title: Text(run.title),
          actions: [
            if (!runs.finished)
              TextButton(
                onPressed: _end,
                child: Text(AppLocalizations.of(context).endRoutine),
              ),
          ],
        ),
        body: SafeArea(
          child: runs.finished ? _summary(context) : _step(context),
        ),
      );
    },
  );

  Widget _step(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context), text = theme.textTheme;
    final units = Units.of(context);
    final run = runs.run!, step = runs.step!;
    final now = DateTime.now();
    final seconds = run.stepSeconds(now);
    final metres = (runs.metres - run.stepMetres).clamp(0, double.infinity);
    final paused = run.pausedAt != null;
    final following = runs.steps.elementAtOrNull(run.stepIndex + 1);

    final (figure, progress) = switch (step.end) {
      StepEnd.time => (
        clock(Duration(seconds: (step.amount - seconds).clamp(0, 1 << 30))),
        seconds / step.amount,
      ),
      StepEnd.distance => (
        l10n.metresShort((step.amount - metres).clamp(0, 1 << 30).round()),
        metres / step.amount,
      ),
      StepEnd.reps => ('${step.amount}×', null),
      StepEnd.tap => (clock(Duration(seconds: seconds)), null),
    };

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        LinearProgressIndicator(
          value: run.stepIndex / runs.steps.length,
          minHeight: 12,
          borderRadius: BorderRadius.circular(6),
        ),
        const SizedBox(height: 8),
        Text(
          [
            l10n.stepOf(run.stepIndex + 1, runs.steps.length),
            if (step.laps > 1) l10n.lapOf(step.lap, step.laps),
          ].join(' · '),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Center(
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 500),
            switchInCurve: Curves.elasticOut,
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: Emoji(
              step.move == Move.runWalk && !run.jogging ? '🚶' : step.emoji,
              key: ValueKey((run.stepIndex, run.jogging)),
              size: 88,
            ),
          ),
        ),
        Semantics(
          liveRegion: true,
          child: Text(
            step.name,
            textAlign: TextAlign.center,
            style: text.displaySmall,
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            figure,
            style: text.displaySmall?.copyWith(
              fontSize: 72,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        if (progress != null)
          LinearProgressIndicator(
            value: progress.clamp(0, 1).toDouble(),
            minHeight: 14,
            borderRadius: BorderRadius.circular(7),
          ),
        if (step.moves) ...[
          const SizedBox(height: 8),
          Text(
            [
              units.distanceWithUnit(runs.metres),
              if (runs.motion case final log? when log.steps > 0)
                '${log.steps} ${l10n.stepsUnit}',
            ].join(' · '),
            textAlign: TextAlign.center,
            style: text.titleMedium,
          ),
        ],
        if (step.move == Move.runWalk) ...[
          const SizedBox(height: 16),
          ChunkyButton(
            label: run.jogging ? l10n.walkNow : l10n.jogNow,
            icon: run.jogging
                ? Icons.directions_walk_rounded
                : Icons.directions_run_rounded,
            onTap: runs.toggleJog,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.jogTime(clock(Duration(seconds: run.jogSecondsAt(seconds)))),
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ChunkyButton(
                quiet: true,
                label: paused ? l10n.resume : l10n.pause,
                icon: paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                onTap: runs.togglePause,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ChunkyButton(
                quiet: step.move == Move.runWalk,
                label: l10n.next,
                icon: Icons.skip_next_rounded,
                onTap: runs.next,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          following == null
              ? l10n.lastStep
              : l10n.nextUp('${following.emoji} ${following.name}'),
          textAlign: TextAlign.center,
          style: text.bodyLarge,
        ),
      ],
    );
  }

  Widget _summary(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final units = Units.of(context);
    final log = decodeLog(runs.run!.log);
    final total = log.fold(0, (sum, e) => sum + e.seconds);
    final jogged = log.fold(0, (sum, e) => sum + e.jogSeconds);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(child: Emoji('🎉', size: 88)),
        Text(
          l10n.routineDone,
          textAlign: TextAlign.center,
          style: text.displaySmall,
        ),
        Text(
          [
            '${l10n.totalTime} ${clock(Duration(seconds: total))}',
            if (runs.metres > 0) units.distanceWithUnit(runs.metres),
            if (jogged > 0) l10n.jogTime(clock(Duration(seconds: jogged))),
          ].join(' · '),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        ChunkyButton(label: l10n.save, icon: Icons.check_rounded, onTap: _save),
        TextButton(onPressed: _discard, child: Text(l10n.discardRoutine)),
        for (final entry in log)
          ListTile(
            leading: Emoji(entry.step.emoji, size: 26),
            title: Text(entry.step.name),
            subtitle: Text(
              [
                if (entry.step.laps > 1)
                  l10n.lapOf(entry.step.lap, entry.step.laps),
                endText(entry.step, l10n),
              ].join(' · '),
            ),
            trailing: Text(clock(Duration(seconds: entry.seconds))),
          ),
      ],
    );
  }
}
