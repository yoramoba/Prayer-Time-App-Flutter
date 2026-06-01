import 'prayer_time.dart';

class PrayerDay {
  const PrayerDay({
    required this.prayers,
    required this.dateLabel,
    required this.locationLabel,
  });

  final List<PrayerTime> prayers;
  final String dateLabel;
  final String locationLabel;

  PrayerTime? nextPrayer(DateTime now) {
    for (final prayer in prayers) {
      if (prayer.dateTime(now).isAfter(now)) {
        return prayer;
      }
    }
    return null;
  }
}
