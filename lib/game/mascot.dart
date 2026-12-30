import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/emoji.dart';

enum Mood { sleeping, idle, running, paused, done, happy }

Mood moodFor({
  required bool running,
  required bool paused,
  required bool weekDone,
  required DateTime? lastActive,
  required DateTime now,
}) {
  if (running) return paused ? Mood.paused : Mood.running;
  final days = lastActive == null
      ? null
      : DateTime.utc(now.year, now.month, now.day)
            .difference(
              DateTime.utc(lastActive.year, lastActive.month, lastActive.day),
            )
            .inDays;
  if (days == 0) return weekDone ? Mood.happy : Mood.done;
  // A new profile has not been neglected, it has only just begun.
  if (days != null && days >= 4) return Mood.sleeping;
  return Mood.idle;
}

extension on Mood {
  String words(AppLocalizations l10n) => switch (this) {
    Mood.sleeping => l10n.mascotSleeping,
    Mood.idle => l10n.mascotIdle,
    Mood.running => l10n.mascotRunning,
    Mood.paused => l10n.mascotPaused,
    Mood.done => l10n.mascotDone,
    Mood.happy => l10n.mascotHappy,
  };

  String? get extra => switch (this) {
    Mood.sleeping => '💤',
    Mood.running => '💨',
    Mood.paused => '💧',
    Mood.happy => '🎉',
    Mood.idle || Mood.done => null,
  };
}

/// The profile's emoji inside its weekly ring. It moves in short bursts, so
/// an idle screen does not keep drawing frames.
class Mascot extends StatefulWidget {
  const Mascot({
    super.key,
    required this.emoji,
    required this.mood,
    required this.progress,
    required this.color,
  });

  final String emoji;
  final Mood mood;

  /// Share of the weekly target, from 0 to 1.
  final double progress;
  final Color color;

  @override
  State<Mascot> createState() => _MascotState();
}

class _MascotState extends State<Mascot> with TickerProviderStateMixin {
  late final _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..addStatusListener(_again);
  late final _jump = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  Timer? _rest;

  bool get _still => MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _restart();
  }

  @override
  void didUpdateWidget(Mascot old) {
    super.didUpdateWidget(old);
    if (old.mood == widget.mood && old.emoji == widget.emoji) return;
    _restart();
    if (widget.mood == Mood.happy && !_still) _jump.forward(from: 0);
  }

  void _restart() {
    _rest?.cancel();
    if (_still) {
      _loop.value = 0;
    } else {
      _loop.forward(from: 0);
    }
  }

  void _again(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    if (widget.mood == Mood.running) {
      // Restarting inside the status callback is not allowed.
      scheduleMicrotask(() {
        if (mounted && !_still) _loop.forward(from: 0);
      });
    } else {
      _rest = Timer(const Duration(seconds: 3), () => _loop.forward(from: 0));
    }
  }

  @override
  void dispose() {
    _rest?.cancel();
    _loop.dispose();
    _jump.dispose();
    super.dispose();
  }

  void _hello() {
    if (!_still) _jump.forward(from: 0);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(
            '${widget.emoji} ${widget.mood.words(AppLocalizations.of(context))}',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: AppLocalizations.of(context).mascotTap,
    child: GestureDetector(
      onTap: _hello,
      child: SizedBox.square(
        dimension: 124,
        child: TweenAnimationBuilder(
          tween: Tween(end: widget.progress),
          duration: _still ? Duration.zero : const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, progress, child) => CustomPaint(
            painter: _RingPainter(progress, widget.color),
            child: child,
          ),
          child: AnimatedBuilder(
            animation: Listenable.merge([_loop, _jump]),
            builder: (context, _) => Stack(
              alignment: Alignment.center,
              children: [
                _pose(Emoji(widget.emoji, size: 60)),
                if (widget.mood.extra case final extra?)
                  Positioned(
                    right: 14,
                    top: 16 - 6 * sin(_loop.value * pi),
                    child: Emoji(extra, size: 24),
                  ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _pose(Widget emoji) {
    final wave = sin(_loop.value * pi), swing = sin(_loop.value * 2 * pi);
    final (lift, tilt, stretch) = switch (widget.mood) {
      Mood.sleeping => (0.0, 0.25, wave * 0.04),
      Mood.idle || Mood.done => (wave * 8, 0.0, 0.0),
      Mood.running => (swing.abs() * 12, swing * 0.12, 0.0),
      Mood.paused => (0.0, 0.0, wave * 0.06),
      Mood.happy => (wave * 12, swing * 0.15, 0.0),
    };
    final jump = Curves.easeOut.transform(_jump.value);
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..translateByDouble(0, -lift - sin(_jump.value * pi) * 26, 0, 1)
        ..rotateZ(tilt + jump * 2 * pi)
        ..scaleByDouble(1 + stretch, 1 + stretch, 1, 1),
      child: emoji,
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.progress, this.color);

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const width = 11.0;
    final box = (Offset.zero & size).deflate(width / 2);
    final brush = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..color = color.withValues(alpha: 0.18);
    canvas.drawArc(box, 0, 2 * pi, false, brush);
    if (progress > 0) {
      canvas.drawArc(
        box,
        -pi / 2,
        2 * pi * min(progress, 1),
        false,
        brush..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color;
}
