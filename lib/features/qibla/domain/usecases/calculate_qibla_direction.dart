import 'dart:math' as math;

import '../entities/qibla_direction.dart';

class CalculateQiblaDirection {
  static const _makkahLat = 21.4225;
  static const _makkahLng = 39.8262;

  QiblaDirection call({required double latitude, required double longitude}) {
    return QiblaDirection(
      bearing: _bearing(latitude, longitude),
      distanceKm: _distance(latitude, longitude),
    );
  }

  double _bearing(double latitude, double longitude) {
    final lat1 = _radians(latitude);
    final lat2 = _radians(_makkahLat);
    final deltaLng = _radians(_makkahLng - longitude);
    final y = math.sin(deltaLng);
    final x =
        math.cos(lat1) * math.tan(lat2) - math.sin(lat1) * math.cos(deltaLng);
    return (_degrees(math.atan2(y, x)) + 360) % 360;
  }

  double _distance(double latitude, double longitude) {
    const earthRadiusKm = 6371.0;
    final dLat = _radians(_makkahLat - latitude);
    final dLng = _radians(_makkahLng - longitude);
    final lat1 = _radians(latitude);
    final lat2 = _radians(_makkahLat);
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) *
            math.cos(lat2) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    return earthRadiusKm * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  double _radians(double degrees) => degrees * math.pi / 180;
  double _degrees(double radians) => radians * 180 / math.pi;
}
