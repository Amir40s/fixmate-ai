import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  final SharedPreferences _prefs;
  AppPrefs(this._prefs);

  static const _onboardingKey = 'has_seen_onboarding';
  static const _themeKey = 'theme_mode';

  bool get hasSeenOnboarding => _prefs.getBool(_onboardingKey) ?? false;
  String get themeMode => _prefs.getString(_themeKey) ?? 'dark';

  Future<void> setOnboardingComplete() async {
    await _prefs.setBool(_onboardingKey, true);
  }

  Future<void> setThemeMode(String mode) async {
    await _prefs.setString(_themeKey, mode);
  }
}

final appPrefsProvider = Provider<AppPrefs>((ref) {
  throw UnimplementedError('AppPrefs must be initialized in main');
});
