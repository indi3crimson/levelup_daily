import 'package:flutter/widgets.dart';

import '../data/database.dart';
import '../l10n/app_localizations.dart';
import '../widgets/ticking.dart';

/// Makes the settings available to every screen, sheets included.
class SettingsScope extends InheritedWidget {
  const SettingsScope({
    super.key,
    required this.settings,
    required super.child,
  });

  final AppSettings settings;

  static AppSettings of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SettingsScope>()!.settings;

  @override
  bool updateShouldNotify(SettingsScope old) => old.settings != settings;
}

/// Turns metres into text in kilometres or miles.
class Units {
  const Units(this.l10n, {required this.miles});

  Units.of(BuildContext context)
    : this(
        AppLocalizations.of(context),
        miles: SettingsScope.of(context).miles,
      );

  final AppLocalizations l10n;
  final bool miles;

  static const metresPerMile = 1609.344;

  double get metresPerUnit => miles ? metresPerMile : 1000;
  String get unit => miles ? l10n.miles : l10n.kilometres;
  String get speedUnit => miles ? l10n.milesPerHour : l10n.kmPerHour;
  String get paceUnit => miles ? l10n.pacePerMile : l10n.pacePerKm;

  String distance(double metres) => (metres / metresPerUnit).toStringAsFixed(2);

  String distanceWithUnit(double metres) => '${distance(metres)} $unit';

  Duration paceOf(double metres, Duration time) =>
      Duration(seconds: (time.inSeconds * metresPerUnit / metres).round());

  String pace(double metres, Duration time) => clock(paceOf(metres, time));

  String speed(double metres, Duration time) =>
      (metres / metresPerUnit / (time.inSeconds / 3600)).toStringAsFixed(1);
}
