import 'package:flutter/material.dart';

import '../../../../core/services/notification_service.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../../../core/widgets/app_page.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  final _notificationService = NotificationService();
  final _storage = const LocalStorageService();
  bool _prayerNotifications = true;
  bool _azkarNotifications = false;
  bool _eventNotifications = true;
  bool _permissionGranted = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Notifications',
      subtitle: 'Prayer, Azkar, Islamic event, and announcement preferences.',
      icon: Icons.notifications_active_outlined,
      child: Column(
        children: [
          Card(
            child: ListTile(
              leading: Icon(
                _permissionGranted
                    ? Icons.notifications_active
                    : Icons.notifications_off_outlined,
              ),
              title: Text(
                _permissionGranted
                    ? 'Notification permission granted'
                    : 'Notification permission required',
              ),
              subtitle: const Text(
                'Permission is required before Athan reminders can be scheduled.',
              ),
              trailing: FilledButton(
                onPressed: _requestPermission,
                child: const Text('Grant'),
              ),
            ),
          ),
          _NotificationSwitch(
            title: 'Prayer reminders',
            subtitle: 'Athan and pre-prayer notifications.',
            value: _prayerNotifications,
            onChanged: (value) => _saveBool('notify_prayer', value),
          ),
          _NotificationSwitch(
            title: 'Daily Azkar',
            subtitle: 'Morning and evening remembrance reminders.',
            value: _azkarNotifications,
            onChanged: (value) => _saveBool('notify_azkar', value),
          ),
          _NotificationSwitch(
            title: 'Islamic events',
            subtitle: 'Ramadan, Eid, Arafah, Ashura and major dates.',
            value: _eventNotifications,
            onChanged: (value) => _saveBool('notify_events', value),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _permissionGranted
                ? _notificationService.showTestNotification
                : null,
            icon: const Icon(Icons.send_outlined),
            label: const Text('Send test notification'),
          ),
        ],
      ),
    );
  }

  Future<void> _loadSettings() async {
    final prayer = await _storage.getBool('notify_prayer');
    final azkar = await _storage.getBool('notify_azkar');
    final events = await _storage.getBool('notify_events');
    if (!mounted) return;
    setState(() {
      _prayerNotifications = prayer ?? true;
      _azkarNotifications = azkar ?? false;
      _eventNotifications = events ?? true;
    });
  }

  Future<void> _requestPermission() async {
    final granted = await _notificationService.requestPermissions();
    if (!mounted) return;
    setState(() => _permissionGranted = granted);
  }

  Future<void> _saveBool(String key, bool value) async {
    await _storage.setBool(key, value);
    if (!mounted) return;
    setState(() {
      if (key == 'notify_prayer') _prayerNotifications = value;
      if (key == 'notify_azkar') _azkarNotifications = value;
      if (key == 'notify_events') _eventNotifications = value;
    });
  }
}

class _NotificationSwitch extends StatelessWidget {
  const _NotificationSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SwitchListTile(
        secondary: const Icon(Icons.notifications_outlined),
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
