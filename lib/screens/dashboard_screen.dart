// screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'enter_token_screen.dart';
import 'manual_sale_screen.dart';
import 'history_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Welcome, Pump Attendant', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildTile(context, 'Enter Token', Icons.qr_code, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EnterTokenScreen()))),
                  _buildTile(context, 'Manual Sale', Icons.sell, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManualSaleScreen()))),
                  _buildTile(context, 'History', Icons.history, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen()))),
                  _buildTile(context, 'Reports', Icons.assessment, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen()))),
                  _buildTile(context, 'Settings', Icons.settings, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}