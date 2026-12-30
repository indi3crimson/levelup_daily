import '../data/database.dart';

/// Estimated energy from published MET values. Null when the activity or the
/// person's weight gives nothing to work with.
int? caloriesFor(Profile profile, Session session, double? weightKg) {
  if (weightKg == null || session.endedAt == null) return null;
  final hours = session.elapsed(session.endedAt!).inSeconds / 3600;
  if (hours == 0) return null;
  final metres = session.metres;
  final kmh = metres == null ? null : metres / 1000 / hours;
  final met = switch (profile.kind) {
    ProfileKind.jogging => _onFoot(kmh ?? 7),
    ProfileKind.cycling => switch (kmh ?? 15) {
      < 16 => 5.8,
      < 19 => 6.8,
      < 22 => 8.0,
      _ => 10.0,
    },
    ProfileKind.sports => switch (session.sport) {
      Sport.football => 7.0,
      Sport.cricket => 4.8,
      Sport.badminton => 5.5,
      Sport.tennis => 7.3,
      Sport.basketball => 6.5,
      Sport.volleyball || Sport.tableTennis => 4.0,
      Sport.swimming => 5.8,
      Sport.other || null => 5.0,
    },
    ProfileKind.custom when profile.tracking == Tracking.steps => 3.5,
    // The app cannot know how hard a made-up activity is.
    ProfileKind.custom || ProfileKind.office => null,
  };
  return met == null ? null : (met * weightKg * hours).round();
}

double _onFoot(double kmh) => switch (kmh) {
  < 3 => 2.0,
  < 5 => 3.0,
  < 6.5 => 4.3,
  // Running costs about one MET per km/h.
  _ => kmh.clamp(6.5, 20),
};
