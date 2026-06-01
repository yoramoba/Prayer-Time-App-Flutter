import '../../domain/entities/qibla_direction.dart';
import '../../domain/repositories/qibla_repository.dart';
import '../../domain/usecases/calculate_qibla_direction.dart';

class QiblaRepositoryImpl implements QiblaRepository {
  final _calculate = CalculateQiblaDirection();

  @override
  QiblaDirection getDirection({
    required double latitude,
    required double longitude,
  }) {
    return _calculate(latitude: latitude, longitude: longitude);
  }
}
