import '../entities/prayer_day.dart';

abstract class PrayerRepository {
  Future<PrayerDay> getTodayPrayerTimes({
    required String city,
    required String country,
    required int method,
    required int school,
    required Map<String, int> adjustments,
  });
}
