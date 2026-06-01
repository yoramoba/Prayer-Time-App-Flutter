import '../../domain/entities/prayer_day.dart';
import '../../domain/repositories/prayer_repository.dart';
import '../datasources/prayer_remote_datasource.dart';

class PrayerRepositoryImpl implements PrayerRepository {
  PrayerRepositoryImpl({PrayerRemoteDataSource? remoteDataSource})
    : _remoteDataSource = remoteDataSource ?? PrayerRemoteDataSource();

  final PrayerRemoteDataSource _remoteDataSource;

  @override
  Future<PrayerDay> getTodayPrayerTimes({
    required String city,
    required String country,
    required int method,
    required int school,
    required Map<String, int> adjustments,
  }) {
    return _remoteDataSource.getTodayPrayerTimes(
      city: city,
      country: country,
      method: method,
      school: school,
      adjustments: adjustments,
    );
  }
}
