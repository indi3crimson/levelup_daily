import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import '../widgets/chunky_button.dart';
import '../widgets/ticking.dart';
import 'finish_sheet.dart';
import 'motion_tracker.dart';
import 'motion_views.dart';

class TimerPanel extends StatefulWidget {
  const TimerPanel({
    super.key,
    required this.db,
    required this.profile,
    required this.profiles,
    required this.sessions,
  });

  final AppDatabase db;
  final Profile profile;
  final List<Profile> profiles;
  final List<Session> sessions;

  @override
  State<TimerPanel> createState() => _TimerPanelState();
}

class _TimerPanelState extends State<TimerPanel> {
  late Sport _sport = widget.sessions.firstOrNull?.sport ?? Sport.football;

  bool get _isSports => widget.profile.kind == ProfileKind.sports;

  Future<void> _start() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final motion = widget.profile.wantsMotion;
    try {
      if (motion) await MotionTracker.requestPermissions(widget.profile);
      final session = await widget.db.startSession(
        widget.profile,
        DateTime.now(),
        sport: _isSports ? _sport : null,
      );
      if (motion) await MotionTracker.start(widget.profile, session, l10n);
    } on RoutineRunning {
      messenger.showSnackBar(SnackBar(content: Text(l10n.finishRoutineFirst)));
    } on SessionConflict catch (e) {
      final other = widget.profiles.firstWhere(
        (p) => p.id == e.running.profileId,
      );
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.alreadyRunning(other.label(l10n)))),
      );
    }
  }

  Future<void> _togglePause(Session session) async {
    final l10n = AppLocalizations.of(context);
    final motion = widget.profile.wantsMotion;
    final now = DateTime.now();
    if (session.pausedAt == null) {
      await widget.db.pauseSession(session, now);
      if (motion) await MotionTracker.stop();
    } else {
      final resumed = await widget.db.resumeSession(session, now);
      if (motion) await MotionTracker.start(widget.profile, resumed, l10n);
    }
  }

  @override
  Widget build(BuildContext context) {
    final running = widget.sessions.where((s) => s.endedAt == null).firstOrNull;
    return running == null ? _idle(context) : _running(context, running);
  }

  Widget _idle(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final decided = widget.sessions.where((s) => s.result != null).toList();
    final last = widget.sessions.firstOrNull;
    final wins = decided.where((s) => s.result == MatchResult.win).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_isSports) ...[
          Wrap(
            spacing: 8,
            children: [
              for (final sport in Sport.values)
                ChoiceChip(
                  label: Text(sport.label(l10n)),
                  selected: sport == _sport,
                  onSelected: (_) => setState(() => _sport = sport),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        ChunkyButton(
          label: l10n.start,
          icon: Icons.play_arrow_rounded,
          onTap: _start,
        ),
        const SizedBox(height: 8),
        Text(
          [
            l10n.sessionsLogged(widget.sessions.length),
            if (decided.isNotEmpty)
              l10n.winRate((wins / decided.length * 100).round()),
          ].join(' · '),
          textAlign: TextAlign.center,
        ),
        if (widget.profile.goal case final goal?) ..._goal(context, goal),
        if (last != null &&
            widget.profile.wantsMotion &&
            (last.metres != null || last.steps != null)) ...[
          const SizedBox(height: 20),
          LastMotion(db: widget.db, profile: widget.profile, session: last),
        ],
      ],
    );
  }

  List<Widget> _goal(BuildContext context, int goal) {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final today = widget.sessions.where(
      (s) => dayKey(s.startedAt) == dayKey(now),
    );
    final countsSteps = widget.profile.tracking == Tracking.steps;
    final done = countsSteps
        ? today.fold(0, (sum, s) => sum + (s.steps ?? 0))
        : today.fold(Duration.zero, (sum, s) => sum + s.elapsed(now)).inMinutes;
    return [
      const SizedBox(height: 12),
      LinearProgressIndicator(
        value: (done / goal).clamp(0, 1).toDouble(),
        minHeight: 14,
        borderRadius: BorderRadius.circular(7),
      ),
      Text(
        countsSteps ? l10n.stepsOf(done, goal) : l10n.minutesOf(done, goal),
        textAlign: TextAlign.center,
      ),
    ];
  }

  Widget _running(BuildContext context, Session session) {
    final l10n = AppLocalizations.of(context);
    final paused = session.pausedAt != null;
    return Column(
      children: [
        if (session.sport case final sport?)
          Text(
            sport.label(l10n),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        Ticking(
          builder: (context, now) => Text(
            clock(session.elapsed(now)),
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: 64,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        if (widget.profile.wantsMotion)
          LiveMotion(profile: widget.profile, session: session),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ChunkyButton(
                quiet: true,
                label: paused ? l10n.resume : l10n.pause,
                icon: paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                onTap: () => _togglePause(session),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ChunkyButton(
                label: l10n.finish,
                icon: Icons.flag_rounded,
                onTap: () => showFinishSheet(
                  context,
                  widget.db,
                  widget.profile,
                  session,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
