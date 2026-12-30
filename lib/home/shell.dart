import 'dart:async';

import 'package:flutter/material.dart' hide Badge;

import '../dashboard/dashboard_screen.dart';
import '../data/database.dart';
import '../device/device.dart';
import '../device/health.dart';
import '../device/reminders.dart';
import '../game/badges.dart';
import '../game/celebrations.dart';
import '../game/game_text.dart';
import '../game/rules.dart';
import '../l10n/app_localizations.dart';
import '../plan/courses.dart';
import '../plan/plan_screen.dart';
import '../plan/run_controller.dart';
import '../profiles/profile_look.dart';
import '../settings/settings_scope.dart';
import '../tracking/coach.dart';
import '../tracking/motion_tracker.dart';
import '../widgets/confetti.dart';
import 'home_screen.dart';

/// The three tabs, and everything that has to react when a record changes.
class Shell extends StatefulWidget {
  const Shell({super.key, required this.db, required this.profiles});

  final AppDatabase db;
  final ProfileList profiles;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> with WidgetsBindingObserver {
  AppDatabase get db => widget.db;
  AppSettings get _settings => widget.profiles.settings;

  late final _runs = RunController(db);
  final _coach = Coach();
  late final StreamSubscription<Records> _recordsSub;
  late final StreamSubscription<List<Session>> _openSub;
  List<Session> _open = const [];
  Game? _game;
  int _tab = 0;
  int _bursts = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _openSub = db.watchOpenSessions().listen((open) {
      _open = open;
      _coachOpenSession();
    });
    _recordsSub = db.watchRecords().listen(_changed);
    // A routine's session is announced by the routine itself.
    _runs.addListener(_coachOpenSession);
    Device.onOpenProfile(_openProfile);
    WidgetsBinding.instance.addPostFrameCallback((_) => _resume());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _runs
      ..settings = _settings
      ..units = Units.of(context);
  }

  @override
  void didUpdateWidget(Shell old) {
    super.didUpdateWidget(old);
    _runs
      ..settings = _settings
      ..units = Units(AppLocalizations.of(context), miles: _settings.miles);
    if (old.profiles.settings != _settings) {
      _coachOpenSession();
      if (_settings.healthSync && !old.profiles.settings.healthSync) {
        _syncHealth(null);
      }
    }
    if (old.profiles.active.id != widget.profiles.active.id) _updateWidget();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The day may have changed while the app was away.
    final game = _game;
    if (state == AppLifecycleState.resumed && game != null) {
      setState(() => _game = Game.of(game.records, DateTime.now()));
      _planAhead();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _openSub.cancel();
    _recordsSub.cancel();
    _coach.dispose();
    _runs.dispose();
    super.dispose();
  }

  Future<void> _resume() async {
    final launch = await Device.takeLaunchProfile();
    if (launch != null) await _openProfile(launch);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    // Android may have ended tracking while the app was away, such as a
    // reboot. Routines restart their own.
    final run = await db.activeRun();
    for (final session in await db.openSessions()) {
      if (session.id == run?.jogSessionId) continue;
      final profile = _profile(session.profileId);
      if (profile != null && profile.wantsMotion && session.pausedAt == null) {
        await MotionTracker.start(profile, session, l10n);
      }
    }
  }

  Profile? _profile(int id) =>
      widget.profiles.all.where((p) => p.id == id).firstOrNull;

  Future<void> _openProfile(int id) async {
    if (_profile(id) == null) return;
    await db.activateProfile(id);
    if (mounted) setState(() => _tab = 0);
  }

  void _coachOpenSession() {
    if (!mounted) return;
    final session = _open.where((s) {
      final profile = _profile(s.profileId);
      return profile != null &&
          profile.wantsLocation &&
          s.id != _runs.run?.jogSessionId;
    }).firstOrNull;
    _coach.follow(
      _settings.voice ? session : null,
      session == null ? null : _profile(session.profileId),
      _settings,
      _runs.units,
    );
  }

  void _changed(Records records) {
    if (!mounted) return;
    final before = _game, game = Game.of(records, DateTime.now());
    setState(() => _game = game);
    _planAhead();
    _earnBadges(game);
    if (before == null) return;
    if (_settings.healthSync) _syncHealth(before.records);
    final l10n = AppLocalizations.of(context);
    _cheer([
      ...celebrations(before, game, l10n),
      for (final badge in Badge.values)
        if (records.badges.containsKey(badge.name) &&
            !before.records.badges.containsKey(badge.name))
          l10n.celebrateBadge(badge.emoji, badge.label(l10n)),
    ]);
  }

  void _cheer(List<String> news) {
    if (news.isEmpty) return;
    setState(() => _bursts++);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 10),
        showCloseIcon: true,
        content: Text(news.take(4).join('\n')),
      ),
    );
  }

  Future<void> _earnBadges(Game game) async {
    final l10n = AppLocalizations.of(context);
    final lengths = {
      for (final c in builtInCourses(l10n)) c.key: c.workouts.length,
    };
    final earned = badgesFor(
      game,
      finishedCourse: game.records.courses.any(
        (c) => c.nextDay >= (lengths[c.courseKey] ?? 1 << 30),
      ),
    ).map((b) => b.name).where((key) => !game.records.badges.containsKey(key));
    if (earned.isNotEmpty) await db.addBadges(earned, DateTime.now());
  }

  void _planAhead() {
    final l10n = AppLocalizations.of(context);
    Device.setAlarms(
      planAlarms(_game!, l10n, DateTime.now()),
      l10n.reminderChannel,
    );
    _updateWidget();
  }

  void _updateWidget() {
    final profile = widget.profiles.active;
    final state = _game?.profiles[profile.id];
    if (state == null) return;
    final l10n = AppLocalizations.of(context);
    Device.setWidget(widgetData(profile, state, l10n));
  }

  void _syncHealth(Records? before) {
    final game = _game;
    if (game == null) return;
    syncHealth(
      before,
      game.records,
      _settings,
      AppLocalizations.of(context),
      DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final game = _game;
    if (game == null) return const Scaffold();
    return Confetti(
      bursts: _bursts,
      child: Scaffold(
        body: // The tabs handle the top, and the bar below handles the bottom.
        SafeArea(
          top: false,
          bottom: false,
          child: switch (_tab) {
            0 => HomeScreen(
              db: db,
              profiles: widget.profiles,
              game: game,
              runs: _runs,
            ),
            1 => PlanScreen(
              db: db,
              runs: _runs,
              profiles: widget.profiles.all,
              progress: game.records.courses,
            ),
            _ => DashboardScreen(db: db, game: game),
          },
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (tab) => setState(() => _tab = tab),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.bolt_rounded),
              label: l10n.tabToday,
            ),
            NavigationDestination(
              icon: const Icon(Icons.checklist_rounded),
              label: l10n.tabPlan,
            ),
            NavigationDestination(
              icon: const Icon(Icons.bar_chart_rounded),
              label: l10n.tabDashboard,
            ),
          ],
        ),
      ),
    );
  }
}

Map<String, Object> widgetData(
  Profile profile,
  ProfileGame state,
  AppLocalizations l10n,
) => {
  'profile': profile.id,
  'emoji': profile.face,
  'name': profile.label(l10n),
  'done': state.weekDays,
  'target': state.weekTarget,
  'streak': '🔥 ${l10n.streakWeeks(state.streak)}',
  'week': state.weekTarget == 0
      ? l10n.weekOff
      : l10n.weekProgress(state.weekDays, state.weekTarget),
  'action': l10n.start,
};
