import 'package:flutter/material.dart';

import '../attendance/office_panel.dart';
import '../data/database.dart';
import '../game/rules.dart';
import '../l10n/app_localizations.dart';
import '../plan/run_controller.dart';
import '../plan/run_launcher.dart';
import '../profiles/accent_sheet.dart';
import '../profiles/profile_form.dart';
import '../profiles/profile_look.dart';
import '../tracking/daily_panels.dart';
import '../tracking/timer_panel.dart';
import '../widgets/emoji.dart';
import '../widgets/watch.dart';
import 'hero_card.dart';
import 'profile_strip.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.db,
    required this.profiles,
    required this.game,
    required this.runs,
  });

  final AppDatabase db;
  final ProfileList profiles;
  final Game game;
  final RunController runs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final active = profiles.active;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: l10n.editProfile,
            icon: const Icon(Icons.tune_rounded),
            onPressed: () => _openForm(context, active),
          ),
          IconButton(
            tooltip: l10n.changeAccent,
            icon: const Icon(Icons.palette_rounded),
            onPressed: () async {
              final accent = await showAccentSheet(context, active.accent);
              if (accent != null) await db.setAccent(active.id, accent);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ProfileStrip(
                  profiles: profiles,
                  onSelect: (profile) => db.activateProfile(profile.id),
                  onEdit: (profile) => _openForm(context, profile),
                  onReorder: db.reorderProfiles,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: IconButton.filledTonal(
                  tooltip: l10n.newProfile,
                  iconSize: 28,
                  onPressed: () => _openForm(context, null),
                  icon: const Icon(Icons.add_rounded),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              // Narrow sides give each calendar day the 48 points a finger needs.
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
              children: [
                ListenableBuilder(
                  listenable: runs,
                  builder: (context, _) => switch (runs.run) {
                    null => const SizedBox.shrink(),
                    final run => _Running(
                      emoji: run.emoji,
                      title: l10n.partOfRoutine(run.title),
                      onOpen: () => openRun(context, runs),
                    ),
                  },
                ),
                Watch(
                  key: const ValueKey('open sessions'),
                  stream: db.watchOpenSessions,
                  builder: (context, open) => Column(
                    children: [
                      for (final profile in profiles.all)
                        if (profile.id != active.id &&
                            open.any(
                              (s) =>
                                  s.profileId == profile.id &&
                                  s.id != runs.run?.jogSessionId,
                            ))
                          _Running(
                            emoji: profile.face,
                            title: l10n.runningNow(profile.label(l10n)),
                            onOpen: () => db.activateProfile(profile.id),
                          ),
                    ],
                  ),
                ),
                Watch(
                  key: ValueKey(active.id),
                  stream: () => db.watchSessions(active.id),
                  builder: (context, sessions) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HeroCard(
                        profile: active,
                        game: game,
                        open: sessions
                            .where((s) => s.endedAt == null)
                            .firstOrNull,
                      ),
                      const SizedBox(height: 20),
                      ListenableBuilder(
                        listenable: runs,
                        builder: (context, _) => _panel(active, sessions),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel(Profile active, List<Session> sessions) {
    // The routine's own page has the controls for its jogging session.
    if (sessions.any(
      (s) => s.endedAt == null && s.id == runs.run?.jogSessionId,
    )) {
      return const SizedBox.shrink();
    }
    if (active.kind == ProfileKind.office) {
      return OfficePanel(db: db, profile: active, sessions: sessions);
    }
    return switch (active.tracking) {
      Tracking.counter => CounterPanel(
        db: db,
        profile: active,
        sessions: sessions,
      ),
      Tracking.checkIn => CheckInPanel(
        db: db,
        profile: active,
        sessions: sessions,
      ),
      Tracking.timer || Tracking.steps => TimerPanel(
        db: db,
        profile: active,
        profiles: profiles.all,
        sessions: sessions,
      ),
    };
  }

  void _openForm(BuildContext context, Profile? existing) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ProfileForm(db: db, existing: existing),
        ),
      );
}

class _Running extends StatelessWidget {
  const _Running({
    required this.emoji,
    required this.title,
    required this.onOpen,
  });

  final String emoji;
  final String title;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 16),
    child: ListTile(
      leading: Emoji(emoji, size: 26),
      title: Text(title),
      trailing: TextButton(
        onPressed: onOpen,
        child: Text(AppLocalizations.of(context).open),
      ),
    ),
  );
}
