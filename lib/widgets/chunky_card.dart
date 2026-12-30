import 'package:flutter/material.dart';

/// A card on a solid coloured edge. When tappable, it sinks onto that edge.
class ChunkyCard extends StatefulWidget {
  const ChunkyCard({
    super.key,
    required this.child,
    required this.color,
    required this.edgeColor,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final Color color;
  final Color edgeColor;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  State<ChunkyCard> createState() => _ChunkyCardState();
}

class _ChunkyCardState extends State<ChunkyCard> {
  static const _depth = 6.0;
  static final _radius = BorderRadius.circular(24);

  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final sink = _pressed ? _depth : 0.0;
    return AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 90),
      margin: EdgeInsets.only(top: sink),
      padding: EdgeInsets.only(bottom: _depth - sink),
      decoration: BoxDecoration(color: widget.edgeColor, borderRadius: _radius),
      child: Material(
        color: widget.color,
        borderRadius: _radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: (down) => setState(() => _pressed = down),
          child: Padding(padding: widget.padding, child: widget.child),
        ),
      ),
    );
  }
}
