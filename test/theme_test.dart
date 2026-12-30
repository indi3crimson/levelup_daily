import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:levelupdaily/theme/app_theme.dart';
import 'package:levelupdaily/theme/palettes.dart';

double contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return (max(x, y) + 0.05) / (min(x, y) + 0.05);
}

void main() {
  // Extremes a user can reach with the free picker, beside the curated set.
  final accents = [
    for (final p in Palette.values) p.argb,
    0xFF000000,
    0xFFFFFFFF,
    0xFF808080,
    0xFFFFFF00,
    0xFF0000FF,
    0xFF00FF00,
  ];

  for (final brightness in Brightness.values) {
    test('text stays readable on every accent in ${brightness.name} mode', () {
      for (final accent in accents) {
        final s = buildTheme(accent, brightness).colorScheme;
        final pairs = {
          'button': (s.primary, s.onPrimary),
          'hero': (s.primaryContainer, s.onPrimaryContainer),
          'card': (s.surfaceContainerHigh, s.onSurface),
        };
        pairs.forEach((name, pair) {
          expect(
            contrast(pair.$1, pair.$2),
            greaterThanOrEqualTo(4.5),
            reason: '$name on ${accent.toRadixString(16)}',
          );
        });
      }
    });
  }
}
