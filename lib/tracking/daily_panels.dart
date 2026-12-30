import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/chunky_button.dart';

Session? _today(List<Session> sessions) {
  final today = dayKey(DateTime.now());
  return sessions.where((s) => dayKey(s.startedAt) == today).firstOrNull;
}

class CounterPanel extends StatelessWidget {
  const CounterPanel({
    super.key,
    required this.db,
    required this.profile,
    required this.sessions,
  });

  final AppDatabase db;
  final Profile profile;
  final List<Session> sessions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final count = _today(sessions)?.count ?? 0;
    void change(int delta) => db.changeCount(profile.id, DateTime.now(), delta);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton.filledTonal(
              tooltip: l10n.removeOne,
              iconSize: 32,
              onPressed: count == 0 ? null : () => change(-1),
              icon: const Icon(Icons.remove_rounded),
            ),
            Flexible(
              child: FittedBox(
                child: Text(
                  '$count',
                  style: Theme.of(context).textTheme.displaySmall
                      ?.copyWith(fontSize: 72),
                ),
              ),
            ),
            IconButton.filled(
              tooltip: l10n.addOne,
              iconSize: 48,
              onPressed: () => change(1),
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
        Text(switch (profile.goal) {
          final goal? => l10n.goalOf(goal),
          null => l10n.today,
        }),
        if (profile.goal case final goal?)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: LinearProgressIndicator(
              value: (count / goal).clamp(0, 1).toDouble(),
              minHeight: 14,
              borderRadius: BorderRadius.circular(7),
            ),
          ),
      ],
    );
  }
}

class CheckInPanel extends StatelessWidget {
  const CheckInPanel({
    super.key,
    required this.db,
    required this.profile,
    required this.sessions,
  });

  final AppDatabase db;
  final Profile profile;
  final List<Session> sessions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void toggle() => db.toggleCheckIn(profile.id, DateTime.now());
    if (_today(sessions) == null) {
      return ChunkyButton(
        label: l10n.checkIn,
        icon: Icons.check_rounded,
        onTap: toggle,
      );
    }
    return Column(
      children: [
        Icon(
          Icons.verified_rounded,
          size: 56,
          color: Theme.of(context).colorScheme.primary,
        ),
        Text(
          l10n.checkedInToday,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        TextButton(onPressed: toggle, child: Text(l10n.undo)),
      ],
    );
  }
}
