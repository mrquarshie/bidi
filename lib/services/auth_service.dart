// services/auth_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _stationKey = 'station_code';
  static const String _tokenKey = 'auth_token';

  // Login: Store station code and token (assume token from API login)
  static Future<bool> login(String stationCode, String credentials) async {
    // Simulate API login call - replace with actual POST /api/auth/login
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_stationKey, stationCode);
    await prefs.setString(_tokenKey, 'dummy_token'); // Replace with real token
    return true;
  }

  // Check if logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_stationKey) && prefs.containsKey(_tokenKey);
  }

  // Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_stationKey);
    await prefs.remove(_tokenKey);
  }

  // Get station code
  static Future<String?> getStationCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_stationKey);
  }
}