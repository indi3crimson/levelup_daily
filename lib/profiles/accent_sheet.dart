import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/palettes.dart';

/// Returns the chosen ARGB colour, or null when dismissed.
Future<int?> showAccentSheet(BuildContext context, int current) =>
    showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _AccentSheet(current),
    );

class _AccentSheet extends StatefulWidget {
  const _AccentSheet(this.current);

  final int current;

  @override
  State<_AccentSheet> createState() => _AccentSheetState();
}

class _AccentSheetState extends State<_AccentSheet> {
  late HSVColor _color = HSVColor.fromColor(Color(widget.current));

  int get _argb => _color.toColor().toARGB32();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The sheet previews the unsaved colour on itself.
    return Theme(
      data: buildTheme(_argb, Theme.of(context).brightness),
      child: Builder(
        builder: (context) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.chooseAccent,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [for (final p in Palette.values) _swatch(p)],
              ),
              const SizedBox(height: 24),
              Text(
                l10n.customColour,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              _slider(l10n.hue, _color.hue, 360, _color.withHue),
              _slider(
                l10n.richness,
                _color.saturation,
                1,
                _color.withSaturation,
              ),
              _slider(l10n.brightness, _color.value, 1, _color.withValue),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(context, _argb),
                child: Text(l10n.save),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _swatch(Palette palette) {
    final color = Color(palette.argb);
    final selected = palette.argb == _argb;
    return Semantics(
      button: true,
      selected: selected,
      label: palette.name,
      child: InkResponse(
        onTap: () => setState(() => _color = HSVColor.fromColor(color)),
        child: CircleAvatar(
          radius: 24,
          backgroundColor: color,
          child: selected
              ? Icon(
                  Icons.check_rounded,
                  color: color.computeLuminance() > 0.18
                      ? Colors.black
                      : Colors.white,
                )
              : null,
        ),
      ),
    );
  }

  Widget _slider(
    String label,
    double value,
    double max,
    HSVColor Function(double) change,
  ) => Row(
    children: [
      SizedBox(width: 88, child: Text(label)),
      Expanded(
        child: Slider(
          value: value,
          max: max,
          label: label,
          semanticFormatterCallback: (v) =>
              '$label ${(v / max * 100).round()}%',
          onChanged: (v) => setState(() => _color = change(v)),
        ),
      ),
    ],
  );
}
