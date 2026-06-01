import 'package:flutter/material.dart';

import '../../domain/entities/prayer_day.dart';
import '../../domain/entities/prayer_time.dart';

class PrayerDayModel extends PrayerDay {
  const PrayerDayModel({
    required super.prayers,
    required super.dateLabel,
    required super.locationLabel,
  });

  factory PrayerDayModel.fromJson(
    Map<String, dynamic> json, {
    required String city,
    required String country,
  }) {
    final timings = json['timings'] as Map<String, dynamic>;
    final date = json['date'] as Map<String, dynamic>;
    final readableDate = date['readable'] as String? ?? '';
    final hijri = date['hijri'] as Map<String, dynamic>?;
    final hijriDate = hijri == null
        ? null
        : '${hijri['day']} ${hijri['month']?['en']} ${hijri['year']}';

    final entries = [
      ('Fajr', Icons.brightness_5),
      ('Sunrise', Icons.wb_twilight),
      ('Dhuhr', Icons.wb_sunny),
      ('Asr', Icons.sunny_snowing),
      ('Maghrib', Icons.brightness_6),
      ('Isha', Icons.dark_mode),
    ];

    return PrayerDayModel(
      prayers: entries
          .map(
            (entry) => PrayerTimeModel.fromApi(
              name: entry.$1,
              rawTime: timings[entry.$1] as String,
              icon: entry.$2,
            ),
          )
          .toList(),
      dateLabel: hijriDate == null
          ? readableDate
          : '$readableDate | $hijriDate',
      locationLabel: '$city, $country',
    );
  }
}

class PrayerTimeModel extends PrayerTime {
  const PrayerTimeModel({
    required super.name,
    required super.hour,
    required super.minute,
    required super.icon,
  });

  factory PrayerTimeModel.fromApi({
    required String name,
    required String rawTime,
    required IconData icon,
  }) {
    final clean = rawTime.split(' ').first;
    final parts = clean.split(':');

    return PrayerTimeModel(
      name: name,
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
      icon: icon,
    );
  }
}
