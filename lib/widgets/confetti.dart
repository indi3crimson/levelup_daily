import 'dart:math';

import 'package:flutter/material.dart';

/// Rains once over [child] every time [bursts] goes up.
class Confetti extends StatefulWidget {
  const Confetti({super.key, required this.bursts, required this.child});

  final int bursts;
  final Widget child;

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti>
    with SingleTickerProviderStateMixin {
  late final _fall = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  @override
  void didUpdateWidget(Confetti old) {
    super.didUpdateWidget(old);
    if (widget.bursts > old.bursts &&
        !MediaQuery.disableAnimationsOf(context)) {
      _fall.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _fall.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: _ConfettiPainter(_fall, [
                scheme.primary,
                scheme.tertiary,
                scheme.secondary,
                const Color(0xFFFFB800),
              ]),
            ),
          ),
        ),
      ],
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.fall, this.colors) : super(repaint: fall);

  final Animation<double> fall;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (!fall.isAnimating) return;
    final random = Random(7), t = fall.value;
    for (var i = 0; i < 90; i++) {
      final x = random.nextDouble(), delay = random.nextDouble() * 0.35;
      final sway = random.nextDouble() * 30, turn = random.nextDouble() * 12;
      final at = (t - delay) / 0.65;
      if (at <= 0 || at >= 1) continue;
      canvas
        ..save()
        ..translate(
          x * size.width + sin(at * 8 + turn) * sway,
          at * (size.height + 40) - 20,
        )
        ..rotate(at * turn)
        ..drawRect(
          const Rect.fromLTWH(-5, -8, 10, 16),
          Paint()
            ..color = colors[i % colors.length].withValues(
              alpha: at > 0.8 ? (1 - at) * 5 : 1,
            ),
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.colors != colors;
}
