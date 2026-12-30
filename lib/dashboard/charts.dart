import 'dart:math';

import 'package:flutter/material.dart';

import '../game/rules.dart';
import '../data/database.dart';
import '../l10n/app_localizations.dart';

/// Bars in one colour. Tapping or sliding along the chart shows a bar's value
/// above it. The whole chart is one control, because a month's bars are far too
/// thin to hit one by one.
class BarChart extends StatefulWidget {
  const BarChart({
    super.key,
    required this.title,
    required this.values,
    required this.axisLabels,
    required this.names,
    required this.format,
  });

  final String title;
  final List<double> values;

  /// Shown under the bars. An empty one leaves the space blank.
  final List<String> axisLabels;

  /// Full name of each bar, such as "Mon, 5 Jan".
  final List<String> names;
  final String Function(double value) format;

  @override
  State<BarChart> createState() => _BarChartState();
}

class _BarChartState extends State<BarChart> {
  static const _height = 150.0;

  int? _selected;

  String _describe(int index) =>
      AppLocalizations.of(context)
          .chartBar(widget.names[index], widget.format(widget.values[index]));

  /// Null at either end, so a screen reader knows there is nothing further.
  int? _step(int by) {
    final selected = _selected;
    final next = selected == null
        ? (by > 0 ? 0 : widget.values.length - 1)
        : selected + by;
    return next < 0 || next >= widget.values.length ? null : next;
  }

  void _select(int? index) => setState(() => _selected = index);

  Widget _control(Widget child) {
    final selected = _selected, next = _step(1), previous = _step(-1);
    return Semantics(
      slider: true,
      label: widget.title,
      value: selected == null
          ? AppLocalizations.of(context).chartNoSelection
          : _describe(selected),
      increasedValue: next == null ? null : _describe(next),
      decreasedValue: previous == null ? null : _describe(previous),
      onIncrease: next == null ? null : () => _select(next),
      onDecrease: previous == null ? null : () => _select(previous),
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, box) {
          final count = widget.values.length;
          int at(Offset point) =>
              (point.dx / box.maxWidth * count).floor().clamp(0, count - 1);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (tap) {
              final index = at(tap.localPosition);
              _select(index == _selected ? null : index);
            },
            onHorizontalDragStart: (drag) => _select(at(drag.localPosition)),
            onHorizontalDragUpdate: (drag) => _select(at(drag.localPosition)),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context), scheme = theme.colorScheme;
    final top = widget.values.fold(0.0, max);
    final selected = _selected;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.title, style: theme.textTheme.titleMedium),
        Text(
          top == 0
              ? l10n.chartEmpty
              : selected == null
              ? ' '
              : _describe(selected),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: scheme.outlineVariant),
                    bottom: BorderSide(color: scheme.outline),
                  ),
                ),
                child: _control(
                  SizedBox(
                    height: _height,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, value) in widget.values.indexed)
                          Expanded(child: _bar(context, i, value, top)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (top > 0)
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  widget.format(top),
                  style: theme.textTheme.bodySmall,
                ),
              ),
          ],
        ),
        ExcludeSemantics(
          child: Row(
            children: [
              Expanded(
                // Bigger labels would run into each other. The picked bar's
                // name is shown above the chart at full size.
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.3,
                  child: Row(
                    children: [
                      for (final label in widget.axisLabels)
                        Expanded(
                          child: Text(
                            label,
                            textAlign: TextAlign.center,
                            softWrap: false,
                            overflow: TextOverflow.visible,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              // Lines the labels up with the bars beside the top value.
              if (top > 0)
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Visibility.maintain(
                    visible: false,
                    child: Text(
                      widget.format(top),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bar(BuildContext context, int index, double value, double top) {
    final scheme = Theme.of(context).colorScheme;
    final dim = _selected != null && _selected != index;
    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedContainer(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        constraints: const BoxConstraints(maxWidth: 24),
        margin: const EdgeInsets.symmetric(horizontal: 1),
        // A small amount still has to be visible.
        height: value == 0 ? 0 : max(3, (_height - 2) * value / top),
        decoration: BoxDecoration(
          color: dim ? scheme.primary.withValues(alpha: 0.4) : scheme.primary,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
        ),
      ),
    );
  }
}

/// One square a day for 16 weeks, darker with more minutes or records.
class ActivityCalendar extends StatelessWidget {
  const ActivityCalendar({
    super.key,
    required this.amounts,
    required this.today,
  });

  /// Zero to four for each `dayKey`. Missing days are zero.
  final Map<String, int> amounts;
  final DateTime today;

  static const weeks = 16;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final first = addDays(mondayOf(today), -7 * (weeks - 1));
    Color shade(int amount) => amount == 0
        ? scheme.surfaceContainerHighest
        : Color.lerp(
            scheme.surfaceContainerHighest,
            scheme.primary,
            0.25 + amount * 0.1875,
          )!;
    Widget square(int amount) => AspectRatio(
      aspectRatio: 1,
      child: Container(
        margin: const EdgeInsets.all(1.5),
        decoration: BoxDecoration(
          color: shade(amount),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
    final activeDays = [
      for (var i = 0; i < weeks * 7; i++)
        if ((amounts[dayKey(addDays(first, i))] ?? 0) > 0) i,
    ].length;
    return Semantics(
      label: l10n.activityCalendarLabel(activeDays),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              for (var w = 0; w < weeks; w++)
                Expanded(
                  child: Column(
                    children: [
                      for (var d = 0; d < 7; d++)
                        if (addDays(first, w * 7 + d) case final day
                            when !day.isAfter(today))
                          square(amounts[dayKey(day)] ?? 0)
                        else
                          const AspectRatio(aspectRatio: 1),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('${l10n.less} '),
              for (var i = 0; i <= 4; i++)
                SizedBox.square(dimension: 16, child: square(i)),
              Text(' ${l10n.more}'),
            ],
          ),
        ],
      ),
    );
  }
}
