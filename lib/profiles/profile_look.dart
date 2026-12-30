import '../data/database.dart';
import '../l10n/app_localizations.dart';

extension ProfileLook on Profile {
  String get face => emoji ?? kind.face;

  String label(AppLocalizations l10n) =>
      name ??
      switch (kind) {
        ProfileKind.jogging => l10n.profileJogging,
        ProfileKind.cycling => l10n.profileCycling,
        ProfileKind.sports => l10n.profileSports,
        ProfileKind.office => l10n.profileOffice,
        ProfileKind.custom => '',
      };
}

extension KindLook on ProfileKind {
  String get face => switch (this) {
    ProfileKind.jogging => '🏃',
    ProfileKind.cycling => '🚴',
    ProfileKind.sports => '⚽',
    ProfileKind.office => '🏢',
    ProfileKind.custom => '⭐',
  };
}

extension SportLabel on Sport {
  String label(AppLocalizations l10n) => switch (this) {
    Sport.football => l10n.sportFootball,
    Sport.cricket => l10n.sportCricket,
    Sport.badminton => l10n.sportBadminton,
    Sport.tennis => l10n.sportTennis,
    Sport.basketball => l10n.sportBasketball,
    Sport.volleyball => l10n.sportVolleyball,
    Sport.tableTennis => l10n.sportTableTennis,
    Sport.swimming => l10n.sportSwimming,
    Sport.other => l10n.sportOther,
  };
}
