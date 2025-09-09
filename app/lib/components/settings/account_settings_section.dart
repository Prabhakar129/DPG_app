import 'package:dpg_app/components/settings/settings_section.dart';
import 'package:dpg_app/components/settings/settings_tile.dart';
import 'package:dpg_app/components/settings/settings_switch_tile.dart';
import 'package:flutter/material.dart';

class AccountSettingsSection extends StatelessWidget {
  final bool biometricEnabled;
  final ValueChanged<bool> onBiometricChanged;
  final Function(String, Color) showSnackBar;

  const AccountSettingsSection({
    Key? key,
    required this.biometricEnabled,
    required this.onBiometricChanged,
    required this.showSnackBar,
  }) : super(key: key);

  void _changePassword(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: const Text('This will redirect you to the change password screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              showSnackBar("Navigate to change password screen", Colors.blue);
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: 'Account Settings',
      children: [
        SettingsTile(
          icon: Icons.lock_outline,
          title: 'Change Password',
          subtitle: 'Update your account password',
          onTap: () => _changePassword(context),
        ),
        const Divider(),
        SettingsSwitchTile(
          icon: Icons.fingerprint,
          title: 'Biometric Authentication',
          subtitle: 'Use fingerprint or face ID to unlock',
          value: biometricEnabled,
          onChanged: onBiometricChanged,
        ),
      ],
    );
  }
}