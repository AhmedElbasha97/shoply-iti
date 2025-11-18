import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class StorageLocalDataSource {
  final SharedPreferences prefs;
  StorageLocalDataSource._(this.prefs);

  static late final StorageLocalDataSource instance;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    instance = StorageLocalDataSource._(prefs);
  }

  static SharedPreferences get prefsSync => instance.prefs;

  // 🌍 Locale management
  static const activeLocaleKey = 'ACTIVE_LOCALE';
  static const onboardingKey = 'ONBOARDING_DONE';
  static const themeModeKey = 'THEME_MODE'; // ✅ Added key for theme
  static const userIdKey = 'User_id';

  Future<void> saveLocaleCode(String code) async {
    await prefsSync.setString(activeLocaleKey, code);
  }

  Future<String?> getSavedLocaleCode() async {
    return prefsSync.getString(activeLocaleKey);
  }



  Future<void> setActiveLocale(Locale locale) async =>
      prefsSync.setString(activeLocaleKey, locale.languageCode);
  Future<void> setUserId(String userId ) async =>
      prefsSync.setString(userIdKey, userId);

  // 🚀 Onboarding management
  bool get onboardingCompleted => prefsSync.getBool(onboardingKey) ?? false;
  Future<void> setOnboardingCompleted() async =>
      prefsSync.setBool(onboardingKey, true);
  bool userSignedIn()  =>
      prefsSync.containsKey(userIdKey)??true;

  // 🌗 Theme management (NEW)
  bool getThemeIsDark() {
    return prefsSync.getBool(themeModeKey) ?? false;
  }

  Future<void> saveThemeIsDark(bool isDark) async {
    await prefsSync.setBool(themeModeKey, isDark);
  }
}
