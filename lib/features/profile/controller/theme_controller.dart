import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/features/profile/service/user_service.dart';

final userServiceProvider = Provider((ref) => UserService());

/// StateNotifier to manage and update theme state dynamically across the app
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, String>((
  ref,
) {
  return ThemeNotifier(ref.read(userServiceProvider));
});

class ThemeNotifier extends StateNotifier<String> {
  final UserService _userService;

  ThemeNotifier(this._userService) : super('light') {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    state = await _userService.getThemeMode();
  }

  Future<void> toggleTheme(bool isDark) async {
    final newTheme = isDark ? 'dark' : 'light';
    state = newTheme;
    await _userService.saveThemeMode(newTheme);
  }
}
