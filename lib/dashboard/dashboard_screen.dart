import 'package:flutter/material.dart' hide Badge;
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../game/badges.dart';
import '../game/game_text.dart';
import '../game/records.dart';
import '../game/rules.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import '../settings/settings_scope.dart';
import '../settings/settings_screen.dart';
import '../theme/app_theme.dart';
import '../tracking/calories.dart';
import '../widgets/emoji.dart';
import '../widgets/ticking.dart';
import 'charts.dart';
import 'period.dart';
import 'session_page.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.db, required this.game});

  final AppDatabase db;
  final Game game;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  /// Null shows every profile together.
  int? _profileId;
  late Period _period = Period(Span.week, widget.game.now);
  bool _showAll = false;

  Game get game => widget.game;
  List<Profile> get profiles => game.records.profiles;

  /// Falls back to all when the chosen profile has been deleted.
  Profile? get _profile =>
      profiles.where((p) => p.id == _profileId).firstOrNull;

  @override
  Widget build(BuildContext context) {
    final profile = _profile;
    final page = Builder(builder: (context) => _page(context, profile));
    // One profile's dashboard wears that profile's colours.
    return profile == null
        ? page
        : Theme(
            data: buildTheme(profile.accent, Theme.of(context).brightness),
            child: page,
          );
  }

  Widget _page(BuildContext context, Profile? profile) {
    final l10n = AppLocalizations.of(context);
    final finished = [
      for (final s in game.records.sessions)
        if (s.endedAt != null && (profile == null || s.profileId == profile.id))
          s,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabDashboard),
        actions: [
          IconButton(
            tooltip: l10n.settings,
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SettingsScreen(
                  db: widget.db,
                  sessions: game.records.sessions,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text(l10n.allProfiles),
                  selected: profile == null,
                  onSelected: (_) => setState(() => _profileId = null),
                ),
                for (final p in profiles)
                  ChoiceChip(
                    label: Text('${p.face} ${p.label(l10n)}'),
                    selected: p.id == profile?.id,
                    onSelected: (_) => setState(() => _profileId = p.id),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ..._periodPicker(context),
                const SizedBox(height: 12),
                _stats(context, profile, finished),
                const SizedBox(height: 20),
                ?_chart(context, profile, finished),
                _heading(context, l10n.activityCalendar),
                ActivityCalendar(amounts: _amounts(profile), today: game.now),
                _heading(context, l10n.levels),
                if (profile == null) ...[
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Emoji('🌟', size: 28),
                    title: Text(l10n.levelN(game.level)),
                    subtitle: _levelBar(game.xp),
                  ),
                  _quest(
                    context,
                    l10n.questToday,
                    game.daily.label(l10n),
                    game.dailyProgress,
                    game.daily.target,
                  ),
                  _quest(
                    context,
                    l10n.questWeek,
                    game.weekly.label(l10n),
                    game.weeklyProgress,
                    game.weekly.target,
                  ),
                ],
                for (final p in profiles)
                  if (profile == null || p.id == profile.id)
                    _profileLevel(context, p),
                if (profile != null &&
                    (profile.tracking == Tracking.timer ||
                        profile.tracking == Tracking.steps))
                  ..._records(context, profile, finished),
                if (profile == null) ...[
                  _heading(context, l10n.badges),
                  _badges(context),
                ],
                _heading(context, l10n.history),
                if (finished.isEmpty) Text(l10n.historyEmpty),
                for (final s in _showAll ? finished : finished.take(10))
                  _historyRow(context, s),
                if (!_showAll && finished.length > 10)
                  TextButton(
                    onPressed: () => setState(() => _showAll = true),
                    child: Text(l10n.showAll),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 8),
    child: Text(text, style: Theme.of(context).textTheme.titleLarge),
  );

  List<Widget> _periodPicker(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final start = _period.start;
    final name = switch (_period.span) {
      Span.week =>
        '${DateFormat.MMMd().format(start)} – '
            '${DateFormat.MMMd().format(addDays(start, 6))}',
      Span.month => DateFormat.yMMMM().format(start),
      Span.year => '${start.year}',
    };
    return [
      SegmentedButton<Span>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(value: Span.week, label: Text(l10n.periodWeek)),
          ButtonSegment(value: Span.month, label: Text(l10n.periodMonth)),
          ButtonSegment(value: Span.year, label: Text(l10n.periodYear)),
        ],
        selected: {_period.span},
        onSelectionChanged: (choice) =>
            setState(() => _period = Period(choice.first, game.now)),
      ),
      Row(
        children: [
          IconButton(
            tooltip: l10n.previousPeriod,
            onPressed: () => setState(() => _period = _period.move(-1)),
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          Expanded(child: Text(name, textAlign: TextAlign.center)),
          IconButton(
            tooltip: l10n.nextPeriod,
            onPressed: _period.contains(game.now)
                ? null
                : () => setState(() => _period = _period.move(1)),
            icon: const Icon(Icons.chevron_right_rounded),
          ),
        ],
      ),
    ];
  }

  Duration _time(Session s) => s.elapsed(s.endedAt!);

  bool _isOffice(Session s) => _kinds[s.profileId]?.kind == ProfileKind.office;

  Map<int, Profile> get _kinds => {for (final p in profiles) p.id: p};

  String _hours(num minutes) {
    final whole = minutes.round();
    return whole < 60 ? '${whole}m' : '${whole ~/ 60}h ${whole % 60}m';
  }

  Widget _stats(BuildContext context, Profile? profile, List<Session> all) {
    final l10n = AppLocalizations.of(context);
    final units = Units.of(context);
    final weight = SettingsScope.of(context).weightKg;
    final byId = _kinds;
    final sessions = all.where((s) => _period.contains(s.startedAt)).toList();
    final minutes = sessions
        .where((s) => profile != null || !_isOffice(s))
        .fold(0, (sum, s) => sum + _time(s).inMinutes);
    final metres = sessions.fold(0.0, (sum, s) => sum + (s.metres ?? 0));
    final calories = sessions.fold(
      0,
      (sum, s) => sum + (caloriesFor(byId[s.profileId]!, s, weight) ?? 0),
    );
    final days = <String>{
      for (final p in profiles)
        if (profile == null || p.id == profile.id)
          ...game.profiles[p.id]!.activeDays.where(
            (day) => _period.contains(DateTime.parse(day)),
          ),
    };
    final decided = sessions.where((s) => s.result != null);
    final wins = decided.where((s) => s.result == MatchResult.win).length;
    final count = sessions.fold(0, (sum, s) => sum + (s.count ?? 0));
    final tiles = [
      (l10n.statDays, '${days.length}'),
      if (profile?.kind == ProfileKind.office)
        (l10n.statOffice, _hours(minutes))
      else if (profile == null ||
          profile.tracking == Tracking.timer ||
          profile.tracking == Tracking.steps)
        (l10n.statActive, _hours(minutes)),
      if (metres > 0) (l10n.statDistance, units.distanceWithUnit(metres)),
      if (calories > 0) (l10n.statCalories, '≈ $calories'),
      if (profile?.tracking == Tracking.counter) (l10n.statCount, '$count'),
      if (decided.isNotEmpty) (l10n.statWins, '$wins / ${decided.length}'),
    ];
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, box) => Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final (label, value) in tiles)
            MergeSemantics(
              child: Container(
                width: (box.maxWidth - 12) / 2,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      child: Text(
                        value,
                        style: text.headlineMedium?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    Text(
                      label,
                      style: TextStyle(color: scheme.onPrimaryContainer),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget? _chart(BuildContext context, Profile? profile, List<Session> all) {
    final l10n = AppLocalizations.of(context);
    final (title, sessions, value, format) = switch (profile) {
      // Office days are long enough to flatten every other bar.
      null => (
        l10n.chartMinutes,
        all.where((s) => !_isOffice(s)),
        (Session s) => _time(s).inSeconds / 60,
        _hours,
      ),
      Profile(kind: ProfileKind.office) => (
        l10n.chartOffice,
        all,
        (Session s) => _time(s).inSeconds / 60,
        _hours,
      ),
      Profile(tracking: Tracking.counter) => (
        l10n.chartCount,
        all,
        (Session s) => (s.count ?? 0).toDouble(),
        (num v) => '${v.round()}',
      ),
      // A yes or no a day is what the calendar below shows.
      Profile(tracking: Tracking.checkIn) => (null, all, null, null),
      _ => (
        l10n.chartMinutes,
        all,
        (Session s) => _time(s).inSeconds / 60,
        _hours,
      ),
    };
    if (title == null || value == null || format == null) return null;
    final bars = _period.bars;
    return BarChart(
      key: ValueKey((profile?.id, _period.span, _period.start)),
      title: title,
      values: _period.totals(sessions, value),
      axisLabels: [
        for (final (i, bar) in bars.indexed)
          switch (_period.span) {
            Span.week => DateFormat.E().format(bar),
            Span.month => i % 7 == 0 ? '${bar.day}' : '',
            Span.year => DateFormat.MMM().format(bar).substring(0, 1),
          },
      ],
      names: [
        for (final bar in bars)
          _period.span == Span.year
              ? DateFormat.MMMM().format(bar)
              : DateFormat.MMMEd().format(bar),
      ],
      format: format,
    );
  }

  /// Shades for the calendar: minutes where there are any, otherwise a tick.
  Map<String, int> _amounts(Profile? profile) {
    final minutes = <String, int>{};
    for (final s in game.records.sessions) {
      if (s.endedAt == null || _isOffice(s)) continue;
      if (profile != null && s.profileId != profile.id) continue;
      final key = dayKey(s.startedAt);
      minutes[key] = (minutes[key] ?? 0) + _time(s).inMinutes;
    }
    return {
      for (final p in profiles)
        if (profile == null || p.id == profile.id)
          for (final day in game.profiles[p.id]!.activeDays)
            day: switch (minutes[day] ?? 0) {
              0 => profile == null ? 1 : 4,
              < 15 => 1,
              < 30 => 2,
              < 60 => 3,
              _ => 4,
            },
    };
  }

  Widget _levelBar(int xp) {
    final l10n = AppLocalizations.of(context);
    final level = Rules.levelFor(xp);
    final floor = Rules.xpAtLevel(level), next = Rules.xpAtLevel(level + 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: (xp - floor) / (next - floor),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        Text(l10n.xpToNext(next - xp, level + 1)),
      ],
    );
  }

  Widget _profileLevel(BuildContext context, Profile profile) {
    final l10n = AppLocalizations.of(context);
    final state = game.profiles[profile.id]!;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Emoji(profile.face, size: 28),
      title: Text(
        '${profile.label(l10n)} · ${l10n.levelN(state.level)} · '
        '🔥 ${l10n.streakWeeks(state.streak)}',
      ),
      subtitle: _levelBar(state.xp),
    );
  }

  Widget _quest(
    BuildContext context,
    String when,
    String what,
    int progress,
    int target,
  ) {
    final done = progress >= target;
    final l10n = AppLocalizations.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Emoji(done ? '✅' : '🎯', size: 28),
      title: Text(what),
      subtitle: Text(when),
      trailing: Text(
        done ? l10n.questXp(Rules.questXp) : l10n.progressOf(progress, target),
      ),
    );
  }

  List<Widget> _records(
    BuildContext context,
    Profile profile,
    List<Session> sessions,
  ) {
    final l10n = AppLocalizations.of(context);
    final bests = Bests.of(profile.id, sessions);
    final streak = game.profiles[profile.id]!.bestStreak;
    final rows = [
      if (bests.metres case final m?)
        (l10n.recordDistance, Units.of(context).distanceWithUnit(m)),
      if (bests.time case final t?)
        (l10n.recordTime, clock(Duration(seconds: t))),
      if (bests.km case final t?) (l10n.recordKm, clock(Duration(seconds: t))),
      if (bests.fiveKm case final t?)
        (l10n.record5k, clock(Duration(seconds: t))),
      if (bests.steps case final n?) (l10n.recordSteps, '$n'),
      if (streak > 0) (l10n.recordStreak, l10n.streakWeeks(streak)),
    ];
    return [
      _heading(context, l10n.records),
      if (rows.isEmpty) Text(l10n.recordsEmpty),
      for (final (label, value) in rows)
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Emoji('🏅', size: 26),
          title: Text(label),
          trailing: Text(value, style: Theme.of(context).textTheme.titleMedium),
        ),
    ];
  }

  Widget _badges(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final earned = game.records.badges;
    return Wrap(
      spacing: 8,
      runSpacing: 12,
      children: [
        for (final badge in Badge.values)
          if (earned[badge.name] case final at)
            Semantics(
              label: at == null
                  ? l10n.badgeLocked
                  : DateFormat.yMMMd().format(at),
              child: SizedBox(
                width: 92,
                child: Column(
                  children: [
                    Opacity(
                      opacity: at == null ? 0.45 : 1,
                      child: Emoji(at == null ? '🔒' : badge.emoji, size: 34),
                    ),
                    Text(badge.label(l10n), textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  Widget _historyRow(BuildContext context, Session s) {
    final l10n = AppLocalizations.of(context);
    final profile = _kinds[s.profileId]!;
    final time = _time(s);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Emoji(profile.face, size: 28),
      title: Text(s.sport?.label(l10n) ?? profile.label(l10n)),
      subtitle: Text(DateFormat.yMMMEd().add_jm().format(s.startedAt)),
      trailing: Text(
        [
          if (s.count case final count?)
            '$count'
          else if (time > Duration.zero)
            _hours(time.inSeconds / 60),
          if (s.metres case final metres?)
            Units.of(context).distanceWithUnit(metres),
        ].join('\n'),
        textAlign: TextAlign.end,
      ),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => SessionPage(
            db: widget.db,
            profile: profile,
            session: s,
            level: game.profiles[profile.id]!.level,
          ),
        ),
      ),
    );
  }
}
