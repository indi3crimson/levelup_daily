import 'package:flutter/material.dart';

import '../data/database.dart';
import '../game/game_text.dart';
import '../game/mascot.dart';
import '../game/rules.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import '../widgets/chunky_card.dart';

/// The active profile's mascot, level, streak and today's quest.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.profile,
    required this.game,
    required this.open,
  });

  final Profile profile;
  final Game game;

  /// The profile's unfinished session, if there is one.
  final Session? open;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onHero = scheme.onPrimaryContainer;
    final state = game.profiles[profile.id];
    // A profile created a moment ago is not in the game data yet.
    if (state == null) return const SizedBox(height: 230);
    final level = state.level;
    final floor = Rules.xpAtLevel(level), next = Rules.xpAtLevel(level + 1);
    final body = text.bodyLarge?.copyWith(color: onHero);
    return ChunkyCard(
      color: scheme.primaryContainer,
      edgeColor: scheme.primary,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Mascot(
                key: ValueKey(profile.id),
                emoji: profile.face,
                color: onHero,
                progress: state.weekTarget == 0
                    ? 1
                    : state.weekDays / state.weekTarget,
                mood: moodFor(
                  running: open != null,
                  paused: open?.pausedAt != null,
                  weekDone: state.weekDone,
                  lastActive: state.lastActive,
                  now: game.now,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.label(l10n),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.headlineMedium?.copyWith(color: onHero),
                    ),
                    Text(
                      state.weekTarget == 0
                          ? l10n.weekOff
                          : l10n.weekProgress(state.weekDays, state.weekTarget),
                      style: body,
                    ),
                    const SizedBox(height: 4),
                    Text('⭐ ${l10n.levelN(level)}', style: body),
                    Text('🔥 ${l10n.streakWeeks(state.streak)}', style: body),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _Bar(value: (state.xp - floor) / (next - floor), color: onHero),
          Text(
            l10n.xpToNext(next - state.xp, level + 1),
            style: text.bodyMedium?.copyWith(color: onHero),
          ),
          Divider(height: 24, color: onHero.withValues(alpha: 0.3)),
          Row(
            children: [
              Icon(
                game.dailyDone
                    ? Icons.check_circle_rounded
                    : Icons.flag_circle_rounded,
                color: onHero,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${l10n.questToday}: ${game.daily.label(l10n)}',
                  style: text.bodyMedium?.copyWith(color: onHero),
                ),
              ),
              Text(
                game.dailyDone
                    ? l10n.questXp(Rules.questXp)
                    : l10n.progressOf(game.dailyProgress, game.daily.target),
                style: text.labelLarge?.copyWith(color: onHero),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value,
    minHeight: 12,
    color: color,
    backgroundColor: color.withValues(alpha: 0.18),
    borderRadius: BorderRadius.circular(6),
  );
}
