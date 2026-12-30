import 'dart:math';

import 'package:flutter/material.dart';

import 'motion_log.dart';

/// Draws a route's shape in the profile's colours, with no map behind it.
class RouteArt extends StatelessWidget {
  const RouteArt({super.key, required this.segments, required this.label});

  final List<List<GeoPoint>> segments;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      image: true,
      label: label,
      child: AspectRatio(
        aspectRatio: 1.6,
        child: CustomPaint(
          painter: _RoutePainter(
            segments,
            line: scheme.onPrimaryContainer,
            glow: scheme.onPrimaryContainer.withValues(alpha: 0.2),
          ),
        ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  _RoutePainter(this.segments, {required this.line, required this.glow});

  final List<List<GeoPoint>> segments;
  final Color line;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final points = segments.expand((s) => s).toList();
    if (points.length < 2) return;
    final lats = points.map((p) => p.lat), lons = points.map((p) => p.lon);
    final south = lats.reduce(min), north = lats.reduce(max);
    final west = lons.reduce(min), east = lons.reduce(max);
    // A degree of longitude is shorter the further it is from the equator.
    final squeeze = cos((south + north) / 2 * pi / 180);
    final width = (east - west) * squeeze, height = north - south;
    const margin = 20.0;
    final scale = min(
      (size.width - margin * 2) / max(width, 1e-9),
      (size.height - margin * 2) / max(height, 1e-9),
    );
    Offset place(GeoPoint p) => Offset(
      size.width / 2 + ((p.lon - (west + east) / 2) * squeeze) * scale,
      size.height / 2 - (p.lat - (south + north) / 2) * scale,
    );

    final path = Path();
    for (final segment in segments) {
      path.addPolygon(segment.map(place).toList(), false);
    }
    final brush = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(
        path,
        brush
          ..color = glow
          ..strokeWidth = 16,
      )
      ..drawPath(
        path,
        brush
          ..color = line
          ..strokeWidth = 6,
      )
      ..drawCircle(place(points.first), 8, Paint()..color = glow)
      ..drawCircle(place(points.last), 9, Paint()..color = line);
  }

  @override
  bool shouldRepaint(_RoutePainter old) =>
      old.segments != segments || old.line != line;
}
