import 'calculate_qibla_direction.dart';

class GetDistanceToMakkah {
  final _calculate = CalculateQiblaDirection();

  double call({required double latitude, required double longitude}) {
    return _calculate(latitude: latitude, longitude: longitude).distanceKm;
  }
}
