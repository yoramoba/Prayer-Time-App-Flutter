import 'package:flutter/material.dart';

import '../features/azkar/presentation/screens/azkar_screen.dart';
import '../features/hajj_umrah/presentation/screens/hajj_umrah_screen.dart';
import '../features/hijri_calendar/presentation/screens/calendar_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/prayer_times/presentation/screens/prayer_dashboard_screen.dart';
import '../features/qibla/presentation/screens/qibla_screen.dart';
import '../features/quran/presentation/screens/quran_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/tasbih/presentation/screens/tasbih_screen.dart';
import '../shared/models/app_settings.dart';
import '../shared/models/tasbih_state.dart';
import 'localization/app_localization.dart';
import 'theme/app_theme.dart';

class IslamicLifestyleApp extends StatefulWidget {
  const IslamicLifestyleApp({super.key});

  @override
  State<IslamicLifestyleApp> createState() => _IslamicLifestyleAppState();
}

class _IslamicLifestyleAppState extends State<IslamicLifestyleApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islamic Lifestyle',
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: AppShell(
        isDark: _isDark,
        onThemeChanged: (value) => setState(() => _isDark = value),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  final _settings = AppSettings();
  final _tasbih = TasbihState();

  @override
  Widget build(BuildContext context) {
    String t(String key) => AppLocalization.text(key, _settings.language);
    final pages = [
      PrayerDashboardScreen(
        settings: _settings,
        onOpenSettings: () => _goTo(8),
        language: _settings.language,
      ),
      QuranScreen(language: _settings.language),
      const QiblaScreen(),
      const AzkarScreen(),
      TasbihScreen(state: _tasbih),
      const CalendarScreen(),
      const HajjUmrahScreen(),
      const ProfileScreen(),
      SettingsScreen(
        settings: _settings,
        isDark: widget.isDark,
        onThemeChanged: widget.onThemeChanged,
        onChanged: () => setState(() {}),
      ),
    ];

    return Directionality(
      textDirection: _settings.language == 'Arabic'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _goTo,
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: t('home'),
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: t('quran'),
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: t('qibla'),
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: t('azkar'),
            ),
            NavigationDestination(
              icon: Icon(Icons.touch_app_outlined),
              selectedIcon: Icon(Icons.touch_app),
              label: t('tasbih'),
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: t('calendar'),
            ),
            NavigationDestination(
              icon: Icon(Icons.mosque_outlined),
              selectedIcon: Icon(Icons.mosque),
              label: t('hajj'),
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: t('profile'),
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: t('settings'),
            ),
          ],
        ),
      ),
    );
  }

  void _goTo(int index) {
    setState(() => _selectedIndex = index);
  }
}
