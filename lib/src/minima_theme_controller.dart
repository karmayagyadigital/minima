import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MinimaThemeController {
  MinimaThemeController({this.preferenceKey = 'minima_theme_mode'});

  final String preferenceKey;
  final ValueNotifier<ThemeMode> _themeModeNotifier = ValueNotifier<ThemeMode>(
    ThemeMode.system,
  );

  bool _initialized = false;

  ValueListenable<ThemeMode> get themeModeListenable => _themeModeNotifier;
  ThemeMode get currentThemeMode => _themeModeNotifier.value;
  bool get isInitialized => _initialized;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    try {
      final preferences = await SharedPreferences.getInstance();
      final rawThemeMode = preferences.getString(preferenceKey);
      _themeModeNotifier.value = _parseThemeMode(rawThemeMode);
    } catch (_) {}

    _initialized = true;
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (themeMode == _themeModeNotifier.value) {
      return;
    }

    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(preferenceKey, themeMode.name);
    } catch (_) {}

    _themeModeNotifier.value = themeMode;
  }

  Future<void> toggleThemeMode() async {
    final nextThemeMode = switch (_themeModeNotifier.value) {
      ThemeMode.system =>
        PlatformDispatcher.instance.platformBrightness == Brightness.dark
            ? ThemeMode.light
            : ThemeMode.dark,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.light,
    };

    await setThemeMode(nextThemeMode);
  }

  ThemeMode _parseThemeMode(String? rawThemeMode) {
    return switch (rawThemeMode?.trim().toLowerCase()) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}
