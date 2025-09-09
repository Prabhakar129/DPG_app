import 'package:dpg_app/components/settings/settings_section.dart';
import 'package:dpg_app/components/settings/settings_switch_tile.dart';
import 'package:flutter/material.dart';

class AppPreferencesSection extends StatelessWidget {
  final bool notificationsEnabled;
  final bool darkModeEnabled;
  final bool locationEnabled;
  final ValueChanged<bool> onNotificationsChanged;
  final ValueChanged<bool> onDarkModeChanged;
  final ValueChanged<bool> onLocationChanged;

  const AppPreferencesSection({
    Key? key,
    required this.notificationsEnabled,
    required this.darkModeEnabled,
    required this.locationEnabled,
    required this.onNotificationsChanged,
    required this.onDarkModeChanged,
    required this.onLocationChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: 'App Preferences',
      children: [
        SettingsSwitchTile(
          icon: Icons.notifications_outlined,
          title: 'Push Notifications',
          subtitle: 'Receive notifications about updates',
          value: notificationsEnabled,
          onChanged: onNotificationsChanged,
        ),
        const Divider(),
        SettingsSwitchTile(
          icon: Icons.dark_mode_outlined,
          title: 'Dark Mode',
          subtitle: 'Switch to dark theme',
          value: darkModeEnabled,
          onChanged: onDarkModeChanged,
        ),
        const Divider(),
        SettingsSwitchTile(
          icon: Icons.location_on_outlined,
          title: 'Location Services',
          subtitle: 'Allow app to access your location',
          value: locationEnabled,
          onChanged: onLocationChanged,
        ),
      ],
    );
  }
}