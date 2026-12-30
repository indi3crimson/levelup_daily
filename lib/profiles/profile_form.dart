import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../attendance/attendance.dart';
import '../data/database.dart';
import '../device/device.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/palettes.dart';
import '../tracking/motion_tracker.dart';
import '../widgets/chunky_button.dart';
import '../widgets/emoji.dart';
import '../widgets/watch.dart';
import 'accent_sheet.dart';
import 'emoji_sheet.dart';
import 'profile_look.dart';

/// Creates a custom profile, or edits [existing]. Predefined profiles keep
/// their name, icon and tracking, so only their targets are shown.
class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key, required this.db, this.existing});

  final AppDatabase db;
  final Profile? existing;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _goal = TextEditingController(
    text: widget.existing?.goal?.toString(),
  );
  late String _face = widget.existing?.face ?? ProfileKind.custom.face;
  late final _attendance = TextEditingController(
    text: widget.existing?.attendanceTarget?.toString(),
  );
  late int? _reminderAt = widget.existing?.reminderAt;
  late int _reminderDays = widget.existing?.reminderDays ?? 127;
  late int _accent = widget.existing?.accent ?? Palette.mint.argb;
  late Tracking _tracking = widget.existing?.tracking ?? Tracking.timer;
  late int _days = widget.existing?.daysPerWeek ?? 3;
  late int _weeklyOff = widget.existing?.weeklyOff ?? 0;

  bool get _isCustom =>
      (widget.existing?.kind ?? ProfileKind.custom) == ProfileKind.custom;

  @override
  void dispose() {
    _name.dispose();
    _goal.dispose();
    _attendance.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final existing = widget.existing;
    final goal = Value(int.tryParse(_goal.text));
    if (existing == null) {
      await widget.db.createProfile(
        ProfilesCompanion.insert(
          kind: ProfileKind.custom,
          name: Value(_name.text.trim()),
          emoji: Value(_face),
          tracking: _tracking,
          accent: _accent,
          goal: goal,
          daysPerWeek: _days,
          reminderAt: Value(_reminderAt),
          reminderDays: Value(_reminderDays),
        ),
      );
    } else {
      await widget.db.updateProfile(
        existing.id,
        ProfilesCompanion(
          name: _isCustom ? Value(_name.text.trim()) : const Value.absent(),
          emoji: Value(_face),
          accent: Value(_accent),
          goal: goal,
          daysPerWeek: Value(_days),
          weeklyOff: Value(_weeklyOff),
          attendanceTarget: Value(int.tryParse(_attendance.text)),
          reminderAt: Value(_reminderAt),
          reminderDays: Value(_reminderDays),
        ),
      );
    }
    if (mounted) Navigator.pop(context);
  }

  Future<void> _delete(Profile profile) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteProfile),
        content: Text(l10n.deleteProfileBody(profile.label(l10n))),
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
    final open = await widget.db.openSessions();
    for (final session in open.where((s) => s.profileId == profile.id)) {
      if (!profile.wantsMotion) continue;
      await MotionTracker.stop();
      await MotionTracker.deleteLog(session.id);
    }
    await widget.db.deleteProfile(profile.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Theme(
    data: buildTheme(_accent, Theme.of(context).brightness),
    child: Builder(builder: _form),
  );

  Widget _form(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final existing = widget.existing;
    final goalLabel = switch (_tracking) {
      Tracking.steps => l10n.goalSteps,
      Tracking.timer => l10n.goalTimer,
      Tracking.counter => l10n.goalCounter,
      Tracking.checkIn => null,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(existing == null ? l10n.newProfile : l10n.editProfile),
        actions: [
          IconButton(
            tooltip: l10n.changeAccent,
            icon: const Icon(Icons.palette_rounded),
            onPressed: () async {
              final accent = await showAccentSheet(context, _accent);
              if (accent != null) setState(() => _accent = accent);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: Semantics(
                  button: true,
                  label: l10n.changeEmoji,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _changeFace,
                    child: CircleAvatar(
                      radius: 52,
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .primaryContainer,
                      child: Emoji(_face, size: 56),
                    ),
                  ),
                ),
              ),
              TextButton(onPressed: _changeFace, child: Text(l10n.changeEmoji)),
              if (_isCustom) ...[
                TextFormField(
                  controller: _name,
                  maxLength: 24,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: l10n.profileName,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? l10n.nameRequired : null,
                ),
                _heading(context, l10n.howToTrack),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final (tracking, label) in [
                      (Tracking.timer, l10n.trackTimer),
                      (Tracking.steps, l10n.trackSteps),
                      (Tracking.checkIn, l10n.trackCheckIn),
                      (Tracking.counter, l10n.trackCounter),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: tracking == _tracking,
                        onSelected: existing == null
                            ? (_) => setState(() => _tracking = tracking)
                            : null,
                      ),
                  ],
                ),
                Text(l10n.trackingFixed),
              ],
              if (goalLabel != null) ...[
                const SizedBox(height: 20),
                TextFormField(
                  controller: _goal,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: goalLabel,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return null;
                    final goal = int.tryParse(v);
                    return goal == null || goal < 1 || goal > 100000
                        ? l10n.goalInvalid
                        : null;
                  },
                ),
              ],
              _heading(context, l10n.daysTarget),
              Slider(
                value: _days.toDouble(),
                min: 1,
                max: 7,
                divisions: 6,
                label: l10n.weeklyTarget(_days),
                semanticFormatterCallback: (v) => l10n.weeklyTarget(v.round()),
                onChanged: (v) => setState(() => _days = v.round()),
              ),
              Text(l10n.weeklyTarget(_days), textAlign: TextAlign.center),
              if (existing?.kind == ProfileKind.office) ...[
                _heading(context, l10n.weeklyOffDays),
                _weekdays(
                  _weeklyOff,
                  (mask) => setState(() => _weeklyOff = mask),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _attendance,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l10n.attendanceTarget,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return null;
                    final percent = int.tryParse(v);
                    return percent == null || percent < 1 || percent > 100
                        ? l10n.percentInvalid
                        : null;
                  },
                ),
              ],
              const SizedBox(height: 20),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.reminder),
                subtitle: Text(switch (_reminderAt) {
                  null => l10n.reminderOff,
                  final at => l10n.reminderTime(
                    TimeOfDay(hour: at ~/ 60, minute: at % 60).format(context),
                  ),
                }),
                value: _reminderAt != null,
                onChanged: _changeReminder,
              ),
              if (_reminderAt != null) ...[
                Text(l10n.reminderDays),
                _weekdays(
                  _reminderDays,
                  (mask) => setState(() => _reminderDays = mask),
                ),
              ],
              if (existing != null) _position(context, existing.id),
              const SizedBox(height: 28),
              ChunkyButton(
                label: l10n.save,
                icon: Icons.check_rounded,
                onTap: _save,
              ),
              if (existing != null && _isCustom)
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => _delete(existing),
                  child: Text(l10n.deleteProfile),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// The same as holding and dragging in the strip, for anyone who can't drag.
  Widget _position(BuildContext context, int id) {
    final l10n = AppLocalizations.of(context);
    return Watch(
      key: const ValueKey('position'),
      stream: widget.db.watchProfiles,
      builder: (context, profiles) {
        final index = profiles.all.indexWhere((p) => p.id == id);
        final last = profiles.all.length - 1;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _heading(context, l10n.profilePosition),
            Row(
              children: [
                IconButton.filledTonal(
                  tooltip: l10n.moveEarlier,
                  onPressed: index <= 0
                      ? null
                      : () => widget.db.moveProfile(id, -1),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      l10n.progressOf(index + 1, last + 1),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: l10n.moveLater,
                  onPressed: index >= last
                      ? null
                      : () => widget.db.moveProfile(id, 1),
                  icon: const Icon(Icons.arrow_forward_rounded),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<void> _changeFace() async {
    final face = await showEmojiSheet(context, _face);
    if (face != null) setState(() => _face = face);
  }

  Future<void> _changeReminder(bool on) async {
    if (!on) {
      setState(() => _reminderAt = null);
      return;
    }
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final current = _reminderAt ?? 7 * 60;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (time == null || !mounted) return;
    setState(() => _reminderAt = time.hour * 60 + time.minute);
    if (!await Device.requestNotifications()) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.notificationsOff)));
    }
  }

  /// One chip for each weekday bit in [mask].
  Widget _weekdays(int mask, ValueChanged<int> onChanged) => Wrap(
    spacing: 8,
    children: [
      for (var i = 0; i < 7; i++)
        FilterChip(
          label: Text(DateFormat.E().format(DateTime(2026, 1, 5 + i))),
          selected: isOnDay(mask, DateTime(2026, 1, 5 + i)),
          onSelected: (_) => onChanged(mask ^ 1 << i),
        ),
    ],
  );

  Widget _heading(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 8),
    child: Text(text, style: Theme.of(context).textTheme.titleMedium),
  );
}
