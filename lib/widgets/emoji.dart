import 'package:flutter/material.dart';

/// An emoji as a picture. The words beside it carry the meaning.
class Emoji extends StatelessWidget {
  const Emoji(this.emoji, {super.key, required this.size});

  final String emoji;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Text(
      emoji,
      textScaler: TextScaler.noScaling,
      style: TextStyle(fontSize: size, height: 1.2),
    ),
  );
}
