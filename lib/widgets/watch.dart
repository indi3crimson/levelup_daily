import 'package:flutter/widgets.dart';

/// Subscribes once per [key], so rebuilds do not restart the query.
class Watch<T> extends StatefulWidget {
  const Watch({
    required super.key,
    required this.stream,
    required this.builder,
  });

  final Stream<T> Function() stream;
  final Widget Function(BuildContext context, T data) builder;

  @override
  State<Watch<T>> createState() => _WatchState<T>();
}

class _WatchState<T> extends State<Watch<T>> {
  late final _stream = widget.stream();

  @override
  Widget build(BuildContext context) => StreamBuilder<T>(
    stream: _stream,
    builder: (context, snapshot) => snapshot.hasData
        ? widget.builder(context, snapshot.data as T)
        : const SizedBox.shrink(),
  );
}
