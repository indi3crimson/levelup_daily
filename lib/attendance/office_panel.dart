import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/chunky_button.dart';
import '../widgets/ticking.dart';
import '../widgets/watch.dart';
import 'attendance_calendar.dart';
import 'check_in_editor.dart';

class OfficePanel extends StatelessWidget {
  const OfficePanel({
    super.key,
    required this.db,
    required this.profile,
    required this.sessions,
  });

  final AppDatabase db;
  final Profile profile;
  final List<Session> sessions;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _checkInOut(context),
      const SizedBox(height: 20),
      Watch(
        key: ValueKey(profile.id),
        stream: () => db.watchDayMarks(profile.id),
        builder: (context, marks) => AttendanceCalendar(
          db: db,
          profile: profile,
          sessions: sessions,
          marks: marks,
        ),
      ),
    ],
  );

  Widget _checkInOut(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final open = sessions.where((s) => s.endedAt == null).firstOrNull;
    if (open == null) {
      return ChunkyButton(
        label: l10n.checkIn,
        icon: Icons.login_rounded,
        onTap: () => db.startSession(profile, DateTime.now()),
      );
    }
    if (dayKey(open.startedAt) != dayKey(DateTime.now())) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.forgotCheckOut(DateFormat.MMMEd().format(open.startedAt)),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ChunkyButton(
            label: l10n.setCheckOut,
            icon: Icons.schedule_rounded,
            onTap: () => _edit(context, open),
          ),
        ],
      );
    }
    return Column(
      children: [
        Ticking(
          builder: (context, now) => Text(
            clock(open.elapsed(now)),
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: 56,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        TextButton.icon(
          onPressed: () => _edit(context, open),
          icon: const Icon(Icons.edit_rounded, size: 18),
          label: Text(l10n.checkedInAt(_time(context, open.startedAt))),
        ),
        const SizedBox(height: 12),
        ChunkyButton(
          label: l10n.checkOut,
          icon: Icons.logout_rounded,
          onTap: () => db.finishSession(open, DateTime.now()),
        ),
      ],
    );
  }

  void _edit(BuildContext context, Session open) => showCheckInEditor(
    context,
    db,
    profile,
    day: open.startedAt,
    session: open,
  );

  String _time(BuildContext context, DateTime at) =>
      TimeOfDay.fromDateTime(at).format(context);
}
