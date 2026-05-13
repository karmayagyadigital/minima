import 'package:flutter/material.dart';

import 'minima_colors.dart';

@immutable
class MinimaThemeSpec {
  static const Object _unset = Object();

  const MinimaThemeSpec({
    required this.brightness,
    required this.colors,
    this.fontFamily,
    this.fontFamilyFallback,
    this.textTheme,
    this.useMaterial3 = true,
  });

  final Brightness brightness;
  final MinimaColors colors;
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final TextTheme? textTheme;
  final bool useMaterial3;

  MinimaThemeSpec copyWith({
    Brightness? brightness,
    MinimaColors? colors,
    Object? fontFamily = _unset,
    Object? fontFamilyFallback = _unset,
    Object? textTheme = _unset,
    bool? useMaterial3,
  }) {
    return MinimaThemeSpec(
      brightness: brightness ?? this.brightness,
      colors: colors ?? this.colors,
      fontFamily: identical(fontFamily, _unset)
          ? this.fontFamily
          : fontFamily as String?,
      fontFamilyFallback: identical(fontFamilyFallback, _unset)
          ? this.fontFamilyFallback
          : fontFamilyFallback as List<String>?,
      textTheme: identical(textTheme, _unset)
          ? this.textTheme
          : textTheme as TextTheme?,
      useMaterial3: useMaterial3 ?? this.useMaterial3,
    );
  }

  ColorScheme get colorScheme => ColorScheme(
    brightness: brightness,
    primary: colors.primary,
    onPrimary: colors.onPrimary,
    secondary: colors.secondary,
    onSecondary: colors.onSecondary,
    error: colors.error,
    onError: colors.onPrimary,
    surface: colors.surface,
    onSurface: colors.onSurface,
  );
}

@immutable
class MinimaThemeSet {
  const MinimaThemeSet({required this.light, required this.dark});

  final ThemeData light;
  final ThemeData dark;
}
