import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../device/device.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import '../settings/settings_scope.dart';
import '../theme/app_theme.dart';
import '../tracking/calories.dart';
import '../tracking/motion_log.dart';
import '../tracking/motion_views.dart';
import '../tracking/route_art.dart';
import '../widgets/chunky_button.dart';
import '../widgets/confirm.dart';
import '../widgets/emoji.dart';
import '../widgets/ticking.dart';
import '../widgets/watch.dart';

/// One finished session as a picture that can be shared.
class SessionPage extends StatefulWidget {
  const SessionPage({
    super.key,
    required this.db,
    required this.profile,
    required this.session,
    required this.level,
  });

  final AppDatabase db;
  final Profile profile;
  final Session session;
  final int level;

  @override
  State<SessionPage> createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage> {
  final _card = GlobalKey();

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final box =
          _card.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await box.toImage(pixelRatio: 3);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      await Device.shareImage(png!.buffer.asUint8List(), l10n.shareText);
    } on PlatformException {
      messenger.showSnackBar(SnackBar(content: Text(l10n.shareFailed)));
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final sure = await confirm(
      context,
      title: l10n.deleteSession,
      body: l10n.deleteSessionBody,
      action: l10n.delete,
    );
    if (!sure) return;
    await widget.db.deleteSession(widget.session.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Theme(
    data: buildTheme(widget.profile.accent, Theme.of(context).brightness),
    child: Builder(builder: _page),
  );

  Widget _page(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.profile.label(l10n)),
        actions: [
          IconButton(
            tooltip: l10n.deleteSession,
            onPressed: _delete,
            icon: const Icon(Icons.delete_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            RepaintBoundary(key: _card, child: _picture(context)),
            const SizedBox(height: 20),
            ChunkyButton(
              label: l10n.share,
              icon: Icons.share_rounded,
              onTap: _share,
            ),
          ],
        ),
      ),
    );
  }

  Widget _picture(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final profile = widget.profile, s = widget.session;
    final onCard = scheme.onPrimaryContainer;
    final body = text.bodyLarge?.copyWith(color: onCard);
    final time = s.elapsed(s.endedAt!);
    final score = s.ourScore == null ? null : '${s.ourScore} – ${s.theirScore}';
    final calories = caloriesFor(
      profile,
      s,
      SettingsScope.of(context).weightKg,
    );
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Emoji(profile.face, size: 72),
          Text(
            s.sport?.label(l10n) ?? profile.label(l10n),
            textAlign: TextAlign.center,
            style: text.headlineMedium?.copyWith(color: onCard),
          ),
          Text(DateFormat.yMMMMEEEEd().format(s.startedAt), style: body),
          Watch(
            key: ValueKey(s.id),
            stream: () => widget.db.watchRoute(s.id),
            builder: (context, route) => route.isEmpty
                ? const SizedBox(height: 16)
                : RouteArt(
                    segments: decodeRoute(route),
                    label: l10n.routeShape,
                  ),
          ),
          if (s.count case final count?)
            Text('$count', style: text.displaySmall?.copyWith(color: onCard))
          else if (time > Duration.zero)
            Text(
              clock(time),
              style: text.displaySmall?.copyWith(color: onCard),
            ),
          if (s.result case final result?)
            Text(
              [
                switch (result) {
                  MatchResult.win => l10n.win,
                  MatchResult.draw => l10n.draw,
                  MatchResult.loss => l10n.loss,
                },
                ?score,
              ].join(' · '),
              style: text.titleLarge?.copyWith(color: onCard),
            ),
          const SizedBox(height: 8),
          if (s.metres != null || s.steps != null)
            MotionStats(
              profile: profile,
              metres: s.metres ?? 0,
              estimated: s.metresEstimated,
              steps: s.steps,
              time: time,
              calories: calories,
              color: onCard,
            )
          else if (calories != null)
            Text('$calories ${l10n.caloriesUnit}', style: body),
          const SizedBox(height: 16),
          Text(
            '⭐ ${l10n.levelN(widget.level)} · ${l10n.appTitle}',
            style: text.labelLarge?.copyWith(color: onCard),
          ),
        ],
      ),
    );
  }
}
