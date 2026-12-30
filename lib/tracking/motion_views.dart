import 'package:flutter/material.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/chunky_card.dart';
import '../settings/settings_scope.dart';
import '../widgets/watch.dart';
import 'calories.dart';
import 'coach.dart';
import 'motion_log.dart';
import 'motion_tracker.dart';
import 'route_art.dart';

/// Distance, pace or speed, and steps, each shown only when it is known.
class MotionStats extends StatelessWidget {
  const MotionStats({
    super.key,
    required this.profile,
    required this.metres,
    required this.estimated,
    required this.steps,
    required this.time,
    this.calories,
    this.color,
  });

  final Profile profile;
  final double metres;
  final bool estimated;
  final int? steps;
  final Duration time;
  final int? calories;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final units = Units.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 28,
      runSpacing: 8,
      children: [
        _stat(
          context,
          '${estimated ? '≈ ' : ''}${units.distance(metres)}',
          units.unit,
        ),
        // Below 50 m the pace is mostly noise.
        if (metres >= 50 && time > Duration.zero)
          profile.kind == ProfileKind.cycling
              ? _stat(context, units.speed(metres, time), units.speedUnit)
              : _stat(context, units.pace(metres, time), units.paceUnit),
        if (steps case final steps?) _stat(context, '$steps', l10n.stepsUnit),
        if (calories case final calories?)
          _stat(context, '$calories', l10n.caloriesUnit),
      ],
    );
  }

  Widget _stat(BuildContext context, String value, String unit) {
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Column(
        children: [
          Text(value, style: text.headlineMedium?.copyWith(color: color)),
          Text(unit, style: text.bodyMedium?.copyWith(color: color)),
        ],
      ),
    );
  }
}

class LiveMotion extends StatelessWidget {
  const LiveMotion({super.key, required this.profile, required this.session});

  final Profile profile;
  final Session session;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context);
    return Watch(
      key: ValueKey(session.id),
      stream: () => MotionTracker.follow(
        profile,
        session.id,
        stride: settings.strideMetres,
      ),
      builder: (context, log) => Column(
        children: [
          MotionStats(
            profile: profile,
            metres: log.metres,
            estimated: log.isEstimated,
            steps: profile.wantsSteps ? log.steps : null,
            time: movingTime(session, log, autoPause: settings.autoPause),
          ),
          if (settings.autoPause && log.isStill && session.pausedAt == null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(l10n.autoPaused, textAlign: TextAlign.center),
            ),
          if (profile.wantsLocation && !log.hasFix)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                profile.wantsSteps ? l10n.noGpsSteps : l10n.noGpsTimer,
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }
}

class LastMotion extends StatelessWidget {
  const LastMotion({
    super.key,
    required this.db,
    required this.profile,
    required this.session,
  });

  final AppDatabase db;
  final Profile profile;
  final Session session;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final onCard = scheme.onPrimaryContainer;
    return ChunkyCard(
      color: scheme.primaryContainer,
      edgeColor: scheme.primary,
      child: Column(
        children: [
          Text(
            l10n.lastSession,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: onCard),
          ),
          Watch(
            key: ValueKey(session.id),
            stream: () => db.watchRoute(session.id),
            builder: (context, route) => route.isEmpty
                ? const SizedBox(height: 8)
                : RouteArt(
                    segments: decodeRoute(route),
                    label: l10n.routeShape,
                  ),
          ),
          MotionStats(
            profile: profile,
            metres: session.metres ?? 0,
            estimated: session.metresEstimated,
            steps: session.steps,
            time: session.elapsed(DateTime.now()),
            calories: caloriesFor(
              profile,
              session,
              SettingsScope.of(context).weightKg,
            ),
            color: onCard,
          ),
        ],
      ),
    );
  }
}
