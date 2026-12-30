import '../data/database.dart';

/// The best a profile has done. Null means there is nothing to compare yet.
class Bests {
  Bests.of(int profileId, List<Session> sessions) {
    for (final s in sessions) {
      if (s.profileId != profileId || s.endedAt == null) continue;
      final seconds = s.elapsed(s.endedAt!).inSeconds;
      if (seconds > 0) time = _most(time, seconds);
      if (s.metres case final m?) metres = _most(metres, m);
      if (s.steps case final n?) steps = _most(steps, n);
      if (s.bestKmSeconds case final t?) km = _least(km, t);
      if (s.best5kSeconds case final t?) fiveKm = _least(fiveKm, t);
    }
  }

  int? time;
  double? metres;
  int? steps;
  int? km;
  int? fiveKm;

  static T _most<T extends num>(T? a, T b) => a == null || b > a ? b : a;
  static T _least<T extends num>(T? a, T b) => a == null || b < a ? b : a;

  /// Beating an earlier record counts. Setting the very first one does not.
  bool beats(Bests old) {
    bool more(num? now, num? then) => now != null && then != null && now > then;
    return more(time, old.time) ||
        more(metres, old.metres) ||
        more(steps, old.steps) ||
        more(old.km, km) ||
        more(old.fiveKm, fiveKm);
  }
}
