import 'package:flutter/material.dart';

import '../../domain/entities/prayer_time.dart';

class NextPrayerCountdown extends StatelessWidget {
  const NextPrayerCountdown({
    super.key,
    required this.prayer,
    required this.now,
    required this.dateLabel,
    required this.location,
  });

  final PrayerTime? prayer;
  final DateTime now;
  final String dateLabel;
  final String location;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(top: 18),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    location,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const Icon(Icons.calendar_today, size: 18),
                const SizedBox(width: 6),
                Flexible(child: Text(dateLabel, textAlign: TextAlign.end)),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              prayer == null ? 'No more prayers today' : 'Next prayer',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    prayer?.name ?? 'Completed',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Text(
                  prayer?.formattedTime ?? '--:--',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: const Color(0xffd28b00),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(
              value: prayer?.dayProgress(now) ?? 1,
              minHeight: 9,
              borderRadius: BorderRadius.circular(20),
              backgroundColor: colors.surfaceContainerHighest,
              color: const Color(0xffffc857),
            ),
            const SizedBox(height: 12),
            Text(
              prayer == null
                  ? 'May Allah accept your prayers.'
                  : 'Starts in ${prayer!.timeRemaining(now)}',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
