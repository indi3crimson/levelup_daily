import 'package:flutter/material.dart';

/// Every bottom sheet goes through here. Flutter's own `useSafeArea` leaves the
/// bottom edge open, which puts the last button under the navigation bar.
Future<T?> showAppSheet<T>(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) =>
          SafeArea(top: false, child: Builder(builder: builder)),
    );
