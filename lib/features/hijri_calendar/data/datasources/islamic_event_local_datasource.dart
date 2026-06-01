import '../../domain/entities/islamic_event.dart';

class IslamicEventLocalDataSource {
  const IslamicEventLocalDataSource();

  List<IslamicEvent> getEvents() => const [
    IslamicEvent(title: 'Ramadan begins', hijriDate: '1 Ramadan'),
    IslamicEvent(
      title: 'Laylat al-Qadr',
      hijriDate: 'Last 10 nights of Ramadan',
    ),
    IslamicEvent(title: 'Eid Al-Fitr', hijriDate: '1 Shawwal'),
    IslamicEvent(title: 'Arafah Day', hijriDate: '9 Dhul Hijjah'),
    IslamicEvent(title: 'Eid Al-Adha', hijriDate: '10 Dhul Hijjah'),
    IslamicEvent(title: 'Ashura', hijriDate: '10 Muharram'),
  ];
}
