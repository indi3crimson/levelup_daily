import 'package:flutter/material.dart';

/// Builds the whole look from one accent. Fidelity keeps the chosen colour
/// recognisable while Material corrects the text colours placed on it.
ThemeData buildTheme(int accent, Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: Color(accent),
    brightness: brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  final base = ThemeData(colorScheme: scheme, fontFamily: 'Nunito');
  return base.copyWith(textTheme: _heavier(base.textTheme));
}

TextTheme _heavier(TextTheme t) => t.copyWith(
  displaySmall: _weight(t.displaySmall, FontWeight.w900),
  headlineMedium: _weight(t.headlineMedium, FontWeight.w900),
  titleLarge: _weight(t.titleLarge, FontWeight.w800),
  titleMedium: _weight(t.titleMedium, FontWeight.w800),
  bodyLarge: _weight(t.bodyLarge, FontWeight.w600),
  bodyMedium: _weight(t.bodyMedium, FontWeight.w600),
  labelLarge: _weight(t.labelLarge, FontWeight.w800),
);

TextStyle? _weight(TextStyle? style, FontWeight weight) => style?.copyWith(
  fontWeight: weight,
  fontVariations: [FontVariation.weight(weight.value.toDouble())],
);
