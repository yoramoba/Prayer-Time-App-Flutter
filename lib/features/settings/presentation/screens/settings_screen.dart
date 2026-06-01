import 'package:flutter/material.dart';

import '../../../../app/localization/app_localization.dart';
import '../../../../core/widgets/app_form_fields.dart';
import '../../../../core/widgets/app_page.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../shared/models/app_settings.dart';
import '../../../notifications/presentation/screens/notification_settings_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.settings,
    required this.isDark,
    required this.onThemeChanged,
    required this.onChanged,
  });

  final AppSettings settings;
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  final VoidCallback onChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    String t(String key) => AppLocalization.text(key, widget.settings.language);
    return AppPage(
      title: t('settings'),
      subtitle: widget.settings.language == 'Arabic'
          ? 'الملف الشخصي واللغة والصلاة والإشعارات والخصوصية.'
          : 'Guest profile, language, prayer, notification, and privacy.',
      icon: Icons.settings,
      child: Column(
        children: [
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: Text(t('dark_mode')),
              subtitle: Text(t('dark_mode_subtitle')),
              value: widget.isDark,
              onChanged: widget.onThemeChanged,
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: widget.settings.language,
                    decoration: appInputDecoration(
                      context,
                      label: t('language'),
                      icon: Icons.language,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'English',
                        child: Text('English'),
                      ),
                      DropdownMenuItem(value: 'Arabic', child: Text('Arabic')),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => widget.settings.language = value);
                      widget.onChanged();
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: widget.settings.asrSchool,
                    decoration: appInputDecoration(
                      context,
                      label: t('asr_method'),
                      icon: Icons.school_outlined,
                    ),
                    items: const [
                      DropdownMenuItem(value: 0, child: Text('Shafi')),
                      DropdownMenuItem(value: 1, child: Text('Hanafi')),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() => widget.settings.asrSchool = value);
                      widget.onChanged();
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          SectionTitle(title: t('athan_reminders')),
          const SizedBox(height: 8),
          ...widget.settings.athanEnabled.keys.map(
            (name) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: SwitchListTile(
                secondary: const Icon(Icons.notifications_active_outlined),
                title: Text(name),
                subtitle: Text(
                  'Reminder ${widget.settings.reminderMinutesBefore} minutes before prayer',
                ),
                value: widget.settings.athanEnabled[name] ?? true,
                onChanged: (value) {
                  setState(() => widget.settings.athanEnabled[name] = value);
                  widget.onChanged();
                },
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: Text(t('notification_settings')),
              subtitle: Text(t('notification_settings_subtitle')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NotificationSettingsScreen(),
                  ),
                );
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: Text(t('privacy')),
              subtitle: Text(t('privacy_subtitle')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
