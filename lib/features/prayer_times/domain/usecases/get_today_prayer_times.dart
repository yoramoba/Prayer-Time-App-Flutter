import '../entities/prayer_day.dart';
import '../repositories/prayer_repository.dart';

class GetTodayPrayerTimes {
  const GetTodayPrayerTimes(this._repository);

  final PrayerRepository _repository;

  Future<PrayerDay> call({
    required String city,
    required String country,
    required int method,
    required int school,
    required Map<String, int> adjustments,
  }) {
    return _repository.getTodayPrayerTimes(
      city: city,
      country: country,
      method: method,
      school: school,
      adjustments: adjustments,
    );
  }
}
