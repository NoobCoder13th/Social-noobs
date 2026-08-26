import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static const String _themeKey = 'app_theme_mode';

  Future<bool> saveThemeMode(String themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.setString(_themeKey, themeMode);
  }

  Future<String> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey) ?? 'light';
  }
}
