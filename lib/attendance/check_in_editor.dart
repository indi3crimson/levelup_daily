import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/chunky_button.dart';

/// Edits [session], or adds a missed check-in on [day] when it is null.
Future<void> showCheckInEditor(
  BuildContext context,
  AppDatabase db,
  Profile profile, {
  required DateTime day,
  Session? session,
}) => showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _CheckInEditor(db, profile, day, session),
);

class _CheckInEditor extends StatefulWidget {
  const _CheckInEditor(this.db, this.profile, this.day, this.session);

  final AppDatabase db;
  final Profile profile;
  final DateTime day;
  final Session? session;

  @override
  State<_CheckInEditor> createState() => _CheckInEditorState();
}

class _CheckInEditorState extends State<_CheckInEditor> {
  late DateTime _start = widget.session?.startedAt ?? _at(9);
  late DateTime? _end = widget.session == null
      ? _at(18)
      : widget.session!.endedAt;
  String? _error;

  DateTime _at(int hour, [int minute = 0]) =>
      DateTime(widget.day.year, widget.day.month, widget.day.day, hour, minute);

  Future<DateTime?> _pick(String title) async {
    final time = await showTimePicker(
      context: context,
      helpText: title,
      initialTime: TimeOfDay.now(),
    );
    return time == null ? null : _at(time.hour, time.minute);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final end = _end;
    if (_start.isAfter(now) || (end != null && end.isAfter(now))) {
      setState(() => _error = l10n.checkInFuture);
      return;
    }
    if (end != null && end.isBefore(_start)) {
      setState(() => _error = l10n.checkOutBeforeCheckIn);
      return;
    }
    try {
      await widget.db.saveCheckIn(
        widget.profile.id,
        id: widget.session?.id,
        start: _start,
        end: end,
      );
      if (mounted) Navigator.pop(context);
    } on CheckInOverlap {
      if (mounted) setState(() => _error = l10n.checkInOverlap);
    }
  }

  Future<void> _delete(int id) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteCheckIn),
        content: Text(l10n.deleteCheckInBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await widget.db.deleteSession(id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final session = widget.session;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            session == null ? l10n.addCheckIn : l10n.editCheckIn,
            style: theme.textTheme.titleLarge,
          ),
          Text(DateFormat.MMMMEEEEd().format(widget.day)),
          const SizedBox(height: 8),
          _time(Icons.login_rounded, l10n.checkInTime, _start, (picked) {
            _start = picked;
          }),
          _time(Icons.logout_rounded, l10n.checkOutTime, _end, (picked) {
            _end = picked;
          }),
          if (_error case final error?)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  error,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            ),
          const SizedBox(height: 8),
          ChunkyButton(
            label: l10n.save,
            icon: Icons.check_rounded,
            onTap: _save,
          ),
          if (session != null)
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
              ),
              onPressed: () => _delete(session.id),
              child: Text(l10n.deleteCheckIn),
            ),
        ],
      ),
    );
  }

  Widget _time(
    IconData icon,
    String label,
    DateTime? value,
    ValueChanged<DateTime> onPicked,
  ) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon),
    title: Text(label),
    trailing: Text(
      value == null
          ? AppLocalizations.of(context).notCheckedOut
          : TimeOfDay.fromDateTime(value).format(context),
      style: Theme.of(context).textTheme.titleMedium,
    ),
    onTap: () async {
      final picked = await _pick(label);
      if (picked == null) return;
      setState(() {
        onPicked(picked);
        _error = null;
      });
    },
  );
}
