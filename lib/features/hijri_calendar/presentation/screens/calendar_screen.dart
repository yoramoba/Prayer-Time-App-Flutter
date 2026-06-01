import 'package:flutter/material.dart';

import '../../../../core/widgets/app_page.dart';
import '../../../../core/widgets/feedback_panels.dart';
import '../../../../core/widgets/section_title.dart';
import '../../data/datasources/hijri_calendar_remote_datasource.dart';
import '../../data/datasources/islamic_event_local_datasource.dart';
import '../../domain/entities/hijri_day.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final _calendarApi = HijriCalendarRemoteDataSource();
  late Future<List<HijriDay>> _month;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _month = _calendarApi.getMonth(
      gregorianMonth: now.month,
      gregorianYear: now.year,
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final events = const IslamicEventLocalDataSource().getEvents();

    return AppPage(
      title: 'Hijri Calendar',
      subtitle: 'Islamic dates and major event reminders.',
      icon: Icons.calendar_month,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.today),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${now.day}/${now.month}/${now.year}',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const Text(
                          'Hijri date syncs from prayer API on the Home screen.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: 'Current Hijri month'),
          const SizedBox(height: 10),
          FutureBuilder<List<HijriDay>>(
            future: _month,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LoadingPanel();
              }
              if (snapshot.hasError) {
                return ErrorPanel(
                  message: 'Unable to load Hijri calendar.',
                  onRetry: () {
                    setState(() {
                      _month = _calendarApi.getMonth(
                        gregorianMonth: now.month,
                        gregorianYear: now.year,
                      );
                    });
                  },
                );
              }
              final days = snapshot.data ?? const <HijriDay>[];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: days.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          childAspectRatio: 0.82,
                          mainAxisSpacing: 6,
                          crossAxisSpacing: 6,
                        ),
                    itemBuilder: (context, index) {
                      final day = days[index];
                      final isToday = int.tryParse(day.gregorianDay) == now.day;
                      return Container(
                        decoration: BoxDecoration(
                          color: isToday
                              ? Theme.of(context).colorScheme.primaryContainer
                              : Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              day.hijriDay,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              day.gregorianDay,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: 'Important Islamic dates'),
          const SizedBox(height: 10),
          ...events.map(
            (event) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.event_available),
                title: Text(event.title),
                subtitle: Text(event.hijriDate),
                trailing: Switch(value: event.reminderEnabled, onChanged: null),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
