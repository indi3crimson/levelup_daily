import 'dart:math';

typedef GeoPoint = ({double lat, double lon});

/// Turns the tracking service's log lines into distance, steps and a route.
class MotionLog {
  MotionLog({required this.maxSpeed, this.until, this.stride = defaultStride});

  /// Metres per second. Faster movement than this is a GPS error.
  final double maxSpeed;

  /// Readings after this moment are ignored.
  final DateTime? until;

  static const _worstAccuracy = 30.0;
  static const _smallestMove = 4.0;

  static const defaultStride = 0.8;

  /// Slower than this for [_stillAfter] seconds counts as standing still.
  static const _stillSpeed = 0.5;
  static const _stillAfter = 10;

  /// Metres per step, used only when there is no GPS distance.
  final double stride;

  final List<List<GeoPoint>> segments = [];
  double _gpsMetres = 0;
  int steps = 0;
  double _stillMs = 0;
  int _stepsAtMove = 0;
  int? _latestMs;

  /// Time and distance after each accepted move, for the fastest stretch.
  /// Every break in tracking starts a new list.
  final List<List<({int ms, double metres})>> _progress = [];

  ({GeoPoint point, int ms})? _last;
  int? _lastCount;

  bool get hasGps => segments.any((s) => s.length > 1);
  bool get hasFix => segments.any((s) => s.isNotEmpty);

  double get metres => hasGps ? _gpsMetres : steps * stride;
  bool get isEstimated => !hasGps && steps > 0;

  /// Time spent standing still while GPS was watching, up to the last reading.
  int get stillSeconds =>
      ((_stillMs + _stillMsUntil(_latestMs, 0)) / 1000).round();

  bool get isStill => _stillMsUntil(_latestMs, 0) > 0;

  double _stillMsUntil(int? ms, double moved) {
    final last = _last;
    if (last == null || ms == null) return 0;
    final gap = ms - last.ms;
    if (gap < _stillAfter * 1000 || moved / (gap / 1000) > _stillSpeed) {
      return 0;
    }
    // Feet moving without the position changing is a treadmill or poor GPS.
    if (steps - _stepsAtMove > gap / 1000 / 2) return 0;
    // The metres that ended the gap were walked, not stood.
    return max(0, gap - moved / 1.2 * 1000);
  }

  /// Fewest seconds needed for [distance] metres anywhere in the session.
  int? fastest(double distance) {
    int? best;
    for (final part in _progress) {
      var from = 0;
      for (final now in part) {
        while (now.metres - part[from].metres >= distance) {
          final covered = now.metres - part[from].metres;
          // The stretch is slightly long, so scale its time back to [distance].
          final seconds = ((now.ms - part[from].ms) / 1000 * distance / covered)
              .round();
          if (best == null || seconds < best) best = seconds;
          from++;
        }
      }
    }
    return best;
  }

  void add(String line) {
    final parts = line.split(',');
    if (parts.length < 2) return;
    final ms = int.tryParse(parts[1]);
    if (ms == null) return;
    if (until != null && ms > until!.millisecondsSinceEpoch) return;
    switch (parts) {
      case ['S', _]:
        _stillMs += _stillMsUntil(_latestMs, 0);
        _latestMs = null;
        _last = null;
        _lastCount = null;
      case ['C', _, final total]:
        final count = int.tryParse(total);
        if (count == null) return;
        // The counter restarts from zero when the phone reboots.
        steps += max(0, count - (_lastCount ?? count));
        _lastCount = count;
      case ['L', _, final lat, final lon, final accuracy]:
        final values = [lat, lon, accuracy].map(double.tryParse).toList();
        if (values case [final lat?, final lon?, final accuracy?]) {
          _addFix((lat: lat, lon: lon), accuracy, ms);
        }
    }
  }

  void _addFix(GeoPoint point, double accuracy, int ms) {
    if (accuracy > _worstAccuracy) return;
    _latestMs = ms;
    final last = _last;
    if (last == null) {
      segments.add([point]);
      _last = (point: point, ms: ms);
      _stepsAtMove = steps;
      _progress.add([(ms: ms, metres: _gpsMetres)]);
      return;
    }
    final moved = metresBetween(last.point, point);
    // Standing still, GPS wanders within its accuracy. That is not distance.
    if (moved < max(_smallestMove, accuracy / 2)) return;
    if (moved > maxSpeed * (ms - last.ms) / 1000) return;
    _stillMs += _stillMsUntil(ms, moved);
    _stepsAtMove = steps;
    _gpsMetres += moved;
    segments.last.add(point);
    _progress.last.add((ms: ms, metres: _gpsMetres));
    _last = (point: point, ms: ms);
  }
}

double metresBetween(GeoPoint a, GeoPoint b) {
  const earthRadius = 6371000.0;
  double rad(double degrees) => degrees * pi / 180;
  final h =
      pow(sin(rad(b.lat - a.lat) / 2), 2) +
      cos(rad(a.lat)) * cos(rad(b.lat)) * pow(sin(rad(b.lon - a.lon) / 2), 2);
  return 2 * earthRadius * asin(min(1, sqrt(h)));
}

/// `lat,lon lat,lon;lat,lon ...` with one part per unbroken segment.
String encodeRoute(List<List<GeoPoint>> segments) => segments
    .where((s) => s.length > 1)
    .map(
      (s) => s
          .map((p) => '${p.lat.toStringAsFixed(5)},${p.lon.toStringAsFixed(5)}')
          .join(' '),
    )
    .join(';');

List<List<GeoPoint>> decodeRoute(String route) => [
  if (route.isNotEmpty)
    for (final segment in route.split(';'))
      [
        for (final point in segment.split(' '))
          if (point.split(',') case [final lat, final lon])
            (lat: double.parse(lat), lon: double.parse(lon)),
      ],
];
