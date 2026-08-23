import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static const String _themeKey = 'app_theme_mode';

  /// Save theme mode string ('light' or 'dark')
  Future<bool> saveThemeMode(String themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.setString(_themeKey, themeMode);
  }

  /// Read saved theme mode string (defaults to 'light')
  Future<String> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey) ?? 'light';
  }
}
