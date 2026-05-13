import 'package:flutter/material.dart';

@immutable
class MinimaColors extends ThemeExtension<MinimaColors> {
  const MinimaColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.onSurface,
    required this.buttonBackground,
    required this.buttonForeground,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color accent;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color onSurface;
  final Color buttonBackground;
  final Color buttonForeground;
  final Color border;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  static const fallbackLight = MinimaColors(
    primary: Color(0xFF171717),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFFF5F5F5),
    onSecondary: Color(0xFF171717),
    accent: Color(0xFFDC2626),
    background: Color(0xFFFFFFFF),
    onBackground: Color(0xFF0A0A0A),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF0A0A0A),
    buttonBackground: Color(0xFF171717),
    buttonForeground: Color(0xFFFFFFFF),
    border: Color(0xFFE5E5E5),
    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    error: Color(0xFFDC2626),
    info: Color(0xFF525252),
  );

  static const fallbackDark = MinimaColors(
    primary: Color(0xFFFAFAFA),
    onPrimary: Color(0xFF0A0A0A),
    secondary: Color(0xFF262626),
    onSecondary: Color(0xFFFAFAFA),
    accent: Color(0xFFEF4444),
    background: Color(0xFF0A0A0A),
    onBackground: Color(0xFFFAFAFA),
    surface: Color(0xFF0A0A0A),
    onSurface: Color(0xFFFAFAFA),
    buttonBackground: Color(0xFFFAFAFA),
    buttonForeground: Color(0xFF0A0A0A),
    border: Color(0xFF262626),
    success: Color(0xFF4ADE80),
    warning: Color(0xFFF59E0B),
    error: Color(0xFFF87171),
    info: Color(0xFFA3A3A3),
  );

  @override
  MinimaColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? accent,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? onSurface,
    Color? buttonBackground,
    Color? buttonForeground,
    Color? border,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
  }) {
    return MinimaColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      buttonBackground: buttonBackground ?? this.buttonBackground,
      buttonForeground: buttonForeground ?? this.buttonForeground,
      border: border ?? this.border,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
    );
  }

  @override
  MinimaColors lerp(ThemeExtension<MinimaColors>? other, double t) {
    if (other is! MinimaColors) {
      return this;
    }

    return MinimaColors(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t) ?? onSecondary,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      background: Color.lerp(background, other.background, t) ?? background,
      onBackground:
          Color.lerp(onBackground, other.onBackground, t) ?? onBackground,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      onSurface: Color.lerp(onSurface, other.onSurface, t) ?? onSurface,
      buttonBackground:
          Color.lerp(buttonBackground, other.buttonBackground, t) ??
          buttonBackground,
      buttonForeground:
          Color.lerp(buttonForeground, other.buttonForeground, t) ??
          buttonForeground,
      border: Color.lerp(border, other.border, t) ?? border,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      error: Color.lerp(error, other.error, t) ?? error,
      info: Color.lerp(info, other.info, t) ?? info,
    );
  }
}

extension MinimaThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  MinimaColors get minimaColors {
    final brightness = theme.brightness;
    final fallback = brightness == Brightness.dark
        ? MinimaColors.fallbackDark
        : MinimaColors.fallbackLight;
    return theme.extension<MinimaColors>() ?? fallback;
  }

  TextTheme get textTheme => theme.textTheme;
}
