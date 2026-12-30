import 'package:flutter/material.dart';

import 'chunky_card.dart';

class ChunkyButton extends StatelessWidget {
  const ChunkyButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.quiet = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  /// Lower emphasis, for the second action in a pair.
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final foreground = quiet ? scheme.onSurface : scheme.onPrimary;
    return Semantics(
      container: true,
      button: true,
      child: ChunkyCard(
        color: quiet ? scheme.surfaceContainerHighest : scheme.primary,
        edgeColor: quiet
            ? scheme.outlineVariant
            : Color.lerp(scheme.primary, Colors.black, 0.35)!,
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: foreground),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: theme.textTheme.titleMedium?.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
