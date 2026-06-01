class AppSettings {
  String city = 'Dubai';
  String country = 'United Arab Emirates';
  String language = 'English';
  int calculationMethod = 4;
  int asrSchool = 0;
  int reminderMinutesBefore = 10;

  final Map<String, bool> athanEnabled = {
    'Fajr': true,
    'Sunrise': false,
    'Dhuhr': true,
    'Asr': true,
    'Maghrib': true,
    'Isha': true,
  };

  final Map<String, int> adjustments = {
    'Fajr': 0,
    'Sunrise': 0,
    'Dhuhr': 0,
    'Asr': 0,
    'Maghrib': 0,
    'Isha': 0,
  };

  static const methods = <int, String>{
    2: 'ISNA',
    3: 'Muslim World League',
    4: 'Umm Al-Qura',
    5: 'Egyptian Authority',
    8: 'Gulf Region',
    12: 'France',
    13: 'Turkey',
  };
}
