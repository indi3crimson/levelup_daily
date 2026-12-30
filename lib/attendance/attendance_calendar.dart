import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../device/device.dart';
import '../l10n/app_localizations.dart';
import '../widgets/sheet.dart';
import 'attendance.dart';
import 'attendance_csv.dart';
import 'check_in_editor.dart';

class AttendanceCalendar extends StatefulWidget {
  const AttendanceCalendar({
    super.key,
    required this.db,
    required this.profile,
    required this.sessions,
    required this.marks,
  });

  final AppDatabase db;
  final Profile profile;
  final List<Session> sessions;
  final Map<String, DayType> marks;

  @override
  State<AttendanceCalendar> createState() => _AttendanceCalendarState();
}

class _AttendanceCalendarState extends State<AttendanceCalendar> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);

  void _move(int months) =>
      setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final now = DateTime.now();
    final stats = attendanceFor(
      month: _month,
      today: now,
      weeklyOff: widget.profile.weeklyOff,
      sessions: widget.sessions,
      marks: widget.marks,
    );
    final present = {for (final s in widget.sessions) dayKey(s.startedAt)};
    final days = DateTime(_month.year, _month.month + 1, 0).day;
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              tooltip: l10n.previousMonth,
              onPressed: () => _move(-1),
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: Text(
                DateFormat.yMMMM().format(_month),
                textAlign: TextAlign.center,
                style: text.titleMedium,
              ),
            ),
            IconButton(
              tooltip: l10n.nextMonth,
              onPressed: () => _move(1),
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
        if (stats.expected > 0)
          Text(
            [
              l10n.attendancePercent(
                (stats.attended / stats.expected * 100).round(),
              ),
              l10n.attendanceDays(stats.attended, stats.expected),
              l10n.hoursWorked(
                stats.worked.inHours,
                stats.worked.inMinutes % 60,
              ),
            ].join(' · '),
            textAlign: TextAlign.center,
          ),
        if (widget.profile.attendanceTarget case final target?
            when _month.year == now.year && _month.month == now.month)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              _outlook(l10n, target, now),
              textAlign: TextAlign.center,
              style: text.labelLarge,
            ),
          ),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            // 5 January 2026 is a Monday.
            for (var i = 0; i < 7; i++)
              Center(
                child: Text(DateFormat.E().format(DateTime(2026, 1, 5 + i))),
              ),
            for (var i = 1; i < _month.weekday; i++) const SizedBox(),
            for (var d = 1; d <= days; d++)
              _day(DateTime(_month.year, _month.month, d), present, now),
          ],
        ),
        const SizedBox(height: 8),
        Text(l10n.tapDayHint, textAlign: TextAlign.center),
        TextButton.icon(
          onPressed: _export,
          icon: const Icon(Icons.download_rounded),
          label: Text(l10n.exportAttendance),
        ),
      ],
    );
  }

  String _outlook(AppLocalizations l10n, int target, DateTime now) {
    final outlook = attendanceOutlook(
      month: _month,
      today: now,
      weeklyOff: widget.profile.weeklyOff,
      target: target,
      sessions: widget.sessions,
      marks: widget.marks,
    );
    return switch (outlook.canMiss) {
      final days? => l10n.targetMiss(days, target),
      null => l10n.targetGone(target, outlook.best),
    };
  }

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final name = 'attendance-${dayKey(_month).substring(0, 7)}.csv';
    try {
      final saved = await Device.saveText(
        name,
        'text/csv',
        attendanceCsv(
          month: _month,
          today: DateTime.now(),
          weeklyOff: widget.profile.weeklyOff,
          sessions: widget.sessions,
          marks: widget.marks,
          l10n: l10n,
        ),
      );
      if (saved) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.exportSaved)));
      }
    } on PlatformException {
      messenger.showSnackBar(SnackBar(content: Text(l10n.fileFailed)));
    }
  }

  Widget _day(DateTime day, Set<String> present, DateTime now) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final key = dayKey(day);
    final mark = widget.marks[key];
    final off = isOnDay(widget.profile.weeklyOff, day);
    final (color, onColor, icon, label) = switch (mark) {
      _ when present.contains(key) => (
        scheme.primary,
        scheme.onPrimary,
        Icons.check_rounded,
        l10n.dayPresent,
      ),
      DayType.workFromHome => (
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
        Icons.home_rounded,
        l10n.dayWorkFromHome,
      ),
      DayType.leave => (
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
        Icons.beach_access_rounded,
        l10n.dayLeave,
      ),
      DayType.holiday => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
        Icons.celebration_rounded,
        l10n.dayHoliday,
      ),
      DayType.weeklyOff => (
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
        null,
        l10n.dayWeeklyOff,
      ),
      null when off => (
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
        null,
        l10n.dayWeeklyOff,
      ),
      null => (Colors.transparent, scheme.onSurface, null, ''),
    };
    return Semantics(
      button: true,
      label: '${DateFormat.MMMMd().format(day)} $label',
      excludeSemantics: true,
      onTap: () => _choose(day),
      // Also catches taps in the gaps between days.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _choose(day),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Material(
            color: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: key == dayKey(now)
                  ? BorderSide(color: scheme.primary, width: 3)
                  : BorderSide.none,
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _choose(day),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  children: [
                    Text('${day.day}', style: TextStyle(color: onColor)),
                    if (icon != null) Icon(icon, size: 16, color: onColor),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _choose(DateTime day) async {
    final l10n = AppLocalizations.of(context);
    final checkIns = [
      for (final s in widget.sessions.reversed)
        if (dayKey(s.startedAt) == dayKey(day)) s,
    ];
    void edit(Session? session) {
      Navigator.pop(context);
      showCheckInEditor(
        context,
        widget.db,
        widget.profile,
        day: day,
        session: session,
      );
    }

    await showAppSheet<void>(
      context,
      (context) => SingleChildScrollView(
        child: Column(
          children: [
            Text(
              DateFormat.MMMMEEEEd().format(day),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            for (final session in checkIns)
              ListTile(
                leading: const Icon(Icons.edit_rounded),
                title: Text(_times(context, session)),
                onTap: () => edit(session),
              ),
            if (!day.isAfter(DateTime.now()))
              ListTile(
                leading: const Icon(Icons.add_rounded),
                title: Text(l10n.addCheckIn),
                onTap: () => edit(null),
              ),
            const Divider(),
            for (final (type, icon, label) in [
              (DayType.leave, Icons.beach_access_rounded, l10n.dayLeave),
              (DayType.holiday, Icons.celebration_rounded, l10n.dayHoliday),
              (DayType.workFromHome, Icons.home_rounded, l10n.dayWorkFromHome),
              (DayType.weeklyOff, Icons.weekend_rounded, l10n.dayWeeklyOff),
              (null, Icons.backspace_rounded, l10n.dayClear),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                selected: type != null && widget.marks[dayKey(day)] == type,
                onTap: () async {
                  await widget.db.markDay(widget.profile.id, day, type);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  String _times(BuildContext context, Session session) {
    String time(DateTime at) => TimeOfDay.fromDateTime(at).format(context);
    final end = session.endedAt;
    return '${time(session.startedAt)} – '
        '${end == null ? AppLocalizations.of(context).notCheckedOut : time(end)}';
  }
}
