import 'dart:async';

import 'package:flutter/widgets.dart';

/// Rebuilds its child every second with the current time.
class Ticking extends StatefulWidget {
  const Ticking({super.key, required this.builder});

  final Widget Function(BuildContext context, DateTime now) builder;

  @override
  State<Ticking> createState() => _TickingState();
}

class _TickingState extends State<Ticking> {
  late final Timer _timer = Timer.periodic(
    const Duration(seconds: 1),
    (_) => setState(() {}),
  );

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, DateTime.now());
}

String clock(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  final minutes = '${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  return d.inHours == 0 ? minutes : '${d.inHours}:$minutes';
}
