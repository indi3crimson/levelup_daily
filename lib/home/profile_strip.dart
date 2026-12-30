import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../profiles/profile_look.dart';
import '../widgets/emoji.dart';

/// Tap to switch, double tap to edit, hold and drag to reorder.
class ProfileStrip extends StatefulWidget {
  const ProfileStrip({
    super.key,
    required this.profiles,
    required this.onSelect,
    required this.onEdit,
    required this.onReorder,
  });

  final ProfileList profiles;
  final ValueChanged<Profile> onSelect;
  final ValueChanged<Profile> onEdit;
  final ValueChanged<List<int>> onReorder;

  @override
  State<ProfileStrip> createState() => _ProfileStripState();
}

class _ProfileStripState extends State<ProfileStrip> {
  /// Holds the dropped order until the database reports it back.
  late List<Profile> _order = widget.profiles.all;
  ({int id, DateTime at})? _lastTap;
  final _scroll = ScrollController();

  @override
  void didUpdateWidget(ProfileStrip old) {
    super.didUpdateWidget(old);
    if (widget.profiles.all.length > old.profiles.all.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showLast());
    }
    _order = widget.profiles.all;
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// New profiles are added at the end, which may be off-screen.
  void _showLast() {
    if (!mounted) return;
    final end = _scroll.position.maxScrollExtent;
    if (MediaQuery.disableAnimationsOf(context)) {
      _scroll.jumpTo(end);
    } else {
      _scroll.animateTo(
        end,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    }
  }

  // InkWell.onDoubleTap would delay every single tap, so the first tap
  // switches at once and a quick second one opens the editor.
  void _tap(Profile profile) {
    final now = DateTime.now();
    final last = _lastTap;
    if (last != null &&
        last.id == profile.id &&
        now.difference(last.at) < kDoubleTapTimeout) {
      _lastTap = null;
      widget.onEdit(profile);
    } else {
      _lastTap = (id: profile.id, at: now);
      widget.onSelect(profile);
    }
  }

  void _move(int from, int to) {
    setState(() {
      _order = [..._order];
      _order.insert(to, _order.removeAt(from));
    });
    widget.onReorder([for (final p in _order) p.id]);
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 88 + MediaQuery.textScalerOf(context).scale(24),
    child: ReorderableListView(
      scrollDirection: Axis.horizontal,
      scrollController: _scroll,
      itemExtent: 92,
      padding: const EdgeInsets.fromLTRB(12, 8, 0, 8),
      onReorderStart: (_) => HapticFeedback.mediumImpact(),
      onReorderItem: _move,
      proxyDecorator: (child, _, _) => Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(20),
        child: child,
      ),
      children: [
        for (final profile in _order)
          _ProfileTile(
            key: ValueKey(profile.id),
            profile: profile,
            selected: profile.id == widget.profiles.active.id,
            onTap: () => _tap(profile),
          ),
      ],
    ),
  );
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    super.key,
    required this.profile,
    required this.selected,
    required this.onTap,
  });

  final Profile profile;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // Each tile wears its own profile's colours, not the active one's.
    final scheme = ColorScheme.fromSeed(
      seedColor: Color(profile.accent),
      brightness: theme.brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  width: 4,
                  color: selected ? scheme.primary : Colors.transparent,
                ),
              ),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: scheme.primaryContainer,
                child: Emoji(profile.face, size: 28),
              ),
            ),
            Text(
              profile.label(l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: selected ? theme.textTheme.labelLarge : null,
            ),
          ],
        ),
      ),
    );
  }
}
