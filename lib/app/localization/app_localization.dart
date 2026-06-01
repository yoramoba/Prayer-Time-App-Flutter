abstract final class AppLocalization {
  static const supportedLanguages = ['English', 'Arabic'];

  static bool isArabic(String language) => language == 'Arabic';

  static String text(String key, String language) {
    if (!isArabic(language)) return _english[key] ?? key;
    return _arabic[key] ?? _english[key] ?? key;
  }

  static const _english = {
    'app_name': 'Islamic Lifestyle',
    'home': 'Home',
    'quran': 'Quran',
    'qibla': 'Qibla',
    'azkar': 'Azkar',
    'tasbih': 'Tasbih',
    'calendar': 'Calendar',
    'hajj': 'Hajj',
    'profile': 'Profile',
    'settings': 'Settings',
    'quran_subtitle': 'Browse surahs, read Arabic text, and save bookmarks.',
    'surah': 'Surah',
    'sheikh': 'Sheikh / Reciter',
    'play': 'Play',
    'pause': 'Pause',
    'resume': 'Resume',
    'download_audio': 'Download surah audio',
    'dark_mode': 'Dark reading mode',
    'dark_mode_subtitle': 'Supports Quran and app-wide dark mode.',
    'language': 'Language',
    'asr_method': 'Asr method',
    'athan_reminders': 'Athan reminders',
    'notification_settings': 'Notification settings',
    'notification_settings_subtitle':
        'Prayer, Azkar, event, and test notification settings.',
    'privacy': 'Privacy and account controls',
    'privacy_subtitle':
        'Account deletion, authentication, and sync require backend integration.',
  };

  static const _arabic = {
    'app_name': 'نمط الحياة الإسلامي',
    'home': 'الرئيسية',
    'quran': 'القرآن',
    'qibla': 'القبلة',
    'azkar': 'الأذكار',
    'tasbih': 'التسبيح',
    'calendar': 'التقويم',
    'hajj': 'الحج',
    'profile': 'الملف الشخصي',
    'settings': 'الإعدادات',
    'quran_subtitle': 'تصفح السور واقرأ النص العربي واحفظ العلامات.',
    'surah': 'السورة',
    'sheikh': 'الشيخ / القارئ',
    'play': 'تشغيل',
    'pause': 'إيقاف مؤقت',
    'resume': 'استئناف',
    'download_audio': 'تحميل صوت السورة',
    'dark_mode': 'وضع القراءة الداكن',
    'dark_mode_subtitle': 'يدعم القرآن والوضع الداكن في التطبيق.',
    'language': 'اللغة',
    'asr_method': 'طريقة العصر',
    'athan_reminders': 'تنبيهات الأذان',
    'notification_settings': 'إعدادات الإشعارات',
    'notification_settings_subtitle':
        'إعدادات الصلاة والأذكار والمناسبات واختبار الإشعارات.',
    'privacy': 'الخصوصية وحساب المستخدم',
    'privacy_subtitle':
        'حذف الحساب والمصادقة والمزامنة تحتاج إلى تكامل الخادم.',
  };
}
