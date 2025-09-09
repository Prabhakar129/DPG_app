import 'package:dpg_app/components/settings/settings_section.dart';
import 'package:dpg_app/components/settings/settings_tile.dart';
import 'package:flutter/material.dart';

class SupportInfo extends StatelessWidget {
  final Function(String, Color) showSnackBar;

  const SupportInfo({Key? key, required this.showSnackBar}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: 'Support & Information',
      children: [
        SettingsTile(
          icon: Icons.help_outline,
          title: 'Help & Support',
          subtitle: 'Get help and contact support',
          onTap: () => showSnackBar("Navigate to help & support", Colors.blue),
        ),
        const Divider(),
        SettingsTile(
          icon: Icons.privacy_tip_outlined,
          title: 'Privacy Policy',
          subtitle: 'Read our privacy policy',
          onTap: () => showSnackBar("Navigate to privacy policy", Colors.blue),
        ),
        const Divider(),
        SettingsTile(
          icon: Icons.description_outlined,
          title: 'Terms of Service',
          subtitle: 'Read our terms of service',
          onTap: () => showSnackBar("Navigate to terms of service", Colors.blue),
        ),
        const Divider(),
        SettingsTile(
          icon: Icons.info_outline,
          title: 'About',
          subtitle: 'App version and information',
          trailing: Text(
            'v1.0.0',
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          onTap: () => showSnackBar("Navigate to about page", Colors.blue),
        ),
      ],
    );
  }
}