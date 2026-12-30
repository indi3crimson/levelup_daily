import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/backup.dart';
import '../data/database.dart';
import '../device/device.dart';
import '../l10n/app_localizations.dart';
import '../widgets/confirm.dart';
import 'settings_scope.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.db, required this.sessions});

  final AppDatabase db;

  /// For suggesting a step length from past GPS jogs.
  final List<Session> sessions;

  void _say(BuildContext context, String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _setHealth(BuildContext context, bool on) async {
    final l10n = AppLocalizations.of(context);
    if (on) {
      try {
        if (!await Device.healthAvailable()) {
          if (context.mounted) _say(context, l10n.healthMissing);
          return;
        }
        if (!await Device.healthConnect()) {
          if (context.mounted) _say(context, l10n.healthRefused);
          return;
        }
      } on PlatformException {
        if (context.mounted) _say(context, l10n.healthFailed);
        return;
      }
    }
    await db.changeSettings(SettingsCompanion(healthSync: Value(on)));
  }

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    try {
      if (await db.hasLiveSession()) {
        if (context.mounted) _say(context, l10n.backupBusy);
        return;
      }
      final saved = await Device.saveText(
        'levelup-backup-${dayKey(DateTime.now())}.json',
        'application/json',
        await db.exportBackup(),
      );
      if (saved && context.mounted) _say(context, l10n.backupSaved);
    } on PlatformException {
      if (context.mounted) _say(context, l10n.fileFailed);
    }
  }

  Future<void> _import(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    String message;
    try {
      if (await db.hasLiveSession()) {
        if (context.mounted) _say(context, l10n.backupBusy);
        return;
      }
      final text = await Device.openText();
      if (text == null || !context.mounted) return;
      final sure = await confirm(
        context,
        title: l10n.backupImport,
        body: l10n.backupImportBody,
        action: l10n.backupReplace,
      );
      if (!sure) return;
      await db.importBackup(text);
      message = l10n.backupRestored;
    } on BackupTooNew {
      message = l10n.backupTooNew;
    } on FormatException {
      message = l10n.backupInvalid;
    } on PlatformException {
      message = l10n.fileFailed;
    }
    if (context.mounted) _say(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context);
    final stride = strideFrom(sessions);
    void change(SettingsCompanion changes) => db.changeSettings(changes);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: SafeArea(
        child: ListView(
          children: [
            SwitchListTile(
              title: Text(l10n.settingMiles),
              value: settings.miles,
              onChanged: (on) => change(SettingsCompanion(miles: Value(on))),
            ),
            SwitchListTile(
              title: Text(l10n.settingAutoPause),
              subtitle: Text(l10n.settingAutoPauseHint),
              value: settings.autoPause,
              onChanged: (on) =>
                  change(SettingsCompanion(autoPause: Value(on))),
            ),
            SwitchListTile(
              title: Text(l10n.settingVoice),
              subtitle: Text(l10n.settingVoiceHint),
              value: settings.voice,
              onChanged: (on) => change(SettingsCompanion(voice: Value(on))),
            ),
            ListTile(
              title: Text(l10n.settingWeight),
              subtitle: Text(l10n.settingWeightHint),
              trailing: Text(switch (settings.weightKg) {
                final kg? => l10n.weightValue(kg.toStringAsFixed(1)),
                null => l10n.notSet,
              }),
              onTap: () async {
                final answer = await _askNumber(
                  context,
                  label: l10n.weightKg,
                  current: settings.weightKg?.toStringAsFixed(1),
                  min: 20,
                  max: 300,
                );
                if (answer != null) {
                  change(SettingsCompanion(weightKg: Value(answer.$1)));
                }
              },
            ),
            ListTile(
              title: Text(l10n.settingStride),
              subtitle: Text(
                stride == null
                    ? l10n.settingStrideHint
                    : '${l10n.settingStrideHint} '
                          '${l10n.strideFromGps((stride * 100).round())}',
              ),
              trailing: Text(switch (settings.strideMetres) {
                final m? => l10n.strideValue((m * 100).round()),
                null => l10n.notSet,
              }),
              onTap: () async {
                final metres = settings.strideMetres ?? stride;
                final answer = await _askNumber(
                  context,
                  label: l10n.strideCm,
                  current: metres == null ? null : '${(metres * 100).round()}',
                  min: 30,
                  max: 200,
                );
                if (answer != null) {
                  change(
                    SettingsCompanion(
                      strideMetres: Value(switch (answer.$1) {
                        final cm? => cm / 100,
                        null => null,
                      }),
                    ),
                  );
                }
              },
            ),
            SwitchListTile(
              title: Text(l10n.settingHealth),
              subtitle: Text(l10n.settingHealthHint),
              value: settings.healthSync,
              onChanged: (on) => _setHealth(context, on),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.save_alt_rounded),
              title: Text(l10n.backupExport),
              subtitle: Text(l10n.backupExportHint),
              onTap: () => _export(context),
            ),
            ListTile(
              leading: const Icon(Icons.restore_rounded),
              title: Text(l10n.backupImport),
              onTap: () => _import(context),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.lock_rounded),
              title: Text(l10n.privacy),
              subtitle: Text(l10n.privacyBody),
            ),
            ListTile(
              leading: const Icon(Icons.description_rounded),
              title: Text(l10n.licences),
              onTap: () => showLicensePage(
                context: context,
                applicationName: l10n.appTitle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Metres per step over the last few jogs that had both GPS and steps.
double? strideFrom(List<Session> sessions) {
  final usable = sessions
      .where(
        (s) =>
            !s.metresEstimated && (s.metres ?? 0) >= 500 && (s.steps ?? 0) > 0,
      )
      .take(5);
  if (usable.isEmpty) return null;
  final metres = usable.fold(0.0, (sum, s) => sum + s.metres!);
  final stride = metres / usable.fold(0, (sum, s) => sum + s.steps!);
  // Outside this range the step sensor or the GPS was wrong.
  return stride < 0.3 || stride > 2 ? null : stride;
}

/// Null when cancelled. A null inside means the value was cleared.
Future<(double?,)?> _askNumber(
  BuildContext context, {
  required String label,
  required String? current,
  required int min,
  required int max,
}) => showDialog<(double?,)>(
  context: context,
  builder: (_) => _NumberDialog(label, current, min, max),
);

class _NumberDialog extends StatefulWidget {
  const _NumberDialog(this.label, this.current, this.min, this.max);

  final String label;
  final String? current;
  final int min;
  final int max;

  @override
  State<_NumberDialog> createState() => _NumberDialogState();
}

class _NumberDialogState extends State<_NumberDialog> {
  late final _text = TextEditingController(text: widget.current);
  bool _invalid = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _save() {
    final value = double.tryParse(_text.text.trim().replaceAll(',', '.'));
    if (value == null || !(value >= widget.min && value <= widget.max)) {
      setState(() => _invalid = true);
    } else {
      Navigator.pop(context, (value,));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      content: TextField(
        controller: _text,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(
          labelText: widget.label,
          errorText: _invalid ? l10n.numberRange(widget.min, widget.max) : null,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, (null,)),
          child: Text(l10n.clear),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        TextButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
