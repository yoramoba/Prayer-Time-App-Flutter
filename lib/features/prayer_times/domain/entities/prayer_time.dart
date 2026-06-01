import 'package:flutter/material.dart';

class PrayerTime {
  const PrayerTime({
    required this.name,
    required this.hour,
    required this.minute,
    required this.icon,
  });

  final String name;
  final int hour;
  final int minute;
  final IconData icon;

  DateTime dateTime(DateTime day) {
    return DateTime(day.year, day.month, day.day, hour, minute);
  }

  String get formattedTime {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  String timeRemaining(DateTime now) {
    final remaining = dateTime(now).difference(now);
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    if (hours > 0) return '${hours}h ${minutes}m';
    if (minutes > 0) return '${minutes}m ${seconds}s';
    return '${seconds}s';
  }

  double dayProgress(DateTime now) {
    final target = dateTime(now);
    final start = DateTime(now.year, now.month, now.day);
    final total = target.difference(start).inSeconds;
    final elapsed = now.difference(start).inSeconds;

    if (total <= 0) return 1;
    return (elapsed / total).clamp(0, 1);
  }
}
