import 'package:flutter/material.dart';

import 'data/database.dart';
import 'home/shell.dart';
import 'l10n/app_localizations.dart';
import 'settings/settings_scope.dart';
import 'theme/app_theme.dart';
import 'theme/palettes.dart';

class LevelUpApp extends StatefulWidget {
  const LevelUpApp({super.key, required this.db});

  final AppDatabase db;

  @override
  State<LevelUpApp> createState() => _LevelUpAppState();
}

class _LevelUpAppState extends State<LevelUpApp> {
  late final _profiles = widget.db.watchProfiles();

  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: _profiles,
    builder: (context, snapshot) {
      final accent = snapshot.data?.active.accent ?? Palette.ember.argb;
      return MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: buildTheme(accent, Brightness.light),
        darkTheme: buildTheme(accent, Brightness.dark),
        builder: (context, child) => switch (snapshot.data) {
          final data? => SettingsScope(settings: data.settings, child: child!),
          null => child!,
        },
        home: switch (snapshot) {
          AsyncSnapshot(:final data?) => Shell(db: widget.db, profiles: data),
          AsyncSnapshot(hasError: true) => const _LoadFailed(),
          _ => const Scaffold(),
        },
      );
    },
  );
}

class _LoadFailed extends StatelessWidget {
  const _LoadFailed();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          AppLocalizations.of(context).loadFailed,
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
