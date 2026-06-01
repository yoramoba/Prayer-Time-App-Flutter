import '../entities/qibla_direction.dart';

abstract class QiblaRepository {
  QiblaDirection getDirection({
    required double latitude,
    required double longitude,
  });
}
