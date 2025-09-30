// screens/settings_screen.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Logout'),
            leading: const Icon(Icons.logout),
            onTap: () async {
              await AuthService.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
          ),
          ListTile(
            title: const Text('Token Expiry Settings'), // Placeholder for business rules
            leading: const Icon(Icons.timer),
            onTap: () {
              // Implement expiry config
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Token expiry: 24 hours')));
            },
          ),
          ListTile(
            title: const Text('Offline Mode'), // For resilience
            leading: const Icon(Icons.wifi_off),
            trailing: const Icon(Icons.switch_off),
            onTap: () {
              // Toggle offline sync
            },
          ),
        ],
      ),
    );
  }
}