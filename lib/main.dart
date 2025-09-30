import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MobileFuelSystemApp());
}

class MobileFuelSystemApp extends StatelessWidget {
  const MobileFuelSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Fuel System',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}