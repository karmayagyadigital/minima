import 'package:flutter/material.dart';

import 'minima_colors.dart';
import 'minima_theme_spec.dart';

class MinimaThemes {
  MinimaThemes._();

  static const MinimaThemeSpec defaultLightSpec = MinimaThemeSpec(
    brightness: Brightness.light,
    colors: MinimaColors.fallbackLight,
  );

  static const MinimaThemeSpec defaultDarkSpec = MinimaThemeSpec(
    brightness: Brightness.dark,
    colors: MinimaColors.fallbackDark,
  );

  static final ThemeData light = build(defaultLightSpec);
  static final ThemeData dark = build(defaultDarkSpec);

  static MinimaThemeSet fromSpecs({
    required MinimaThemeSpec light,
    required MinimaThemeSpec dark,
  }) {
    return MinimaThemeSet(light: build(light), dark: build(dark));
  }

  static ThemeData build(MinimaThemeSpec spec) {
    final colorScheme = spec.colorScheme;
    final baseTextTheme =
        spec.textTheme ?? ThemeData(brightness: spec.brightness).textTheme;
    final themedTextTheme = _applyFontConfig(baseTextTheme, spec);

    return ThemeData(
      brightness: spec.brightness,
      fontFamily: spec.fontFamily,
      fontFamilyFallback: spec.fontFamilyFallback,
      textTheme: themedTextTheme,
      useMaterial3: spec.useMaterial3,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: spec.colors.background,
      canvasColor: spec.colors.background,
      dividerColor: spec.colors.border,
      disabledColor: spec.colors.border,
      splashColor: spec.colors.accent.withValues(alpha: 0.12),
      highlightColor: spec.colors.accent.withValues(alpha: 0.08),
      appBarTheme: AppBarTheme(
        backgroundColor: spec.colors.background,
        foregroundColor: spec.colors.onBackground,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: spec.colors.surface,
        surfaceTintColor: spec.colors.surface,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: spec.colors.surface,
        iconColor: spec.colors.secondary,
        prefixIconColor: spec.colors.secondary,
        suffixIconColor: spec.colors.secondary,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: spec.colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: spec.colors.primary, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: spec.colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: spec.colors.error, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: spec.colors.buttonBackground,
          foregroundColor: spec.colors.buttonForeground,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: spec.colors.buttonBackground,
          foregroundColor: spec.colors.buttonForeground,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: spec.colors.onBackground,
          backgroundColor: spec.colors.background,
          side: BorderSide(color: spec.colors.border),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: spec.colors.primary),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: spec.colors.surface,
        disabledColor: spec.colors.border,
        selectedColor: spec.colors.accent.withValues(alpha: 0.16),
        secondarySelectedColor: spec.colors.secondary.withValues(alpha: 0.16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: baseTextTheme.bodyMedium?.copyWith(
          color: spec.colors.onSurface,
        ),
        secondaryLabelStyle: baseTextTheme.bodyMedium?.copyWith(
          color: spec.colors.onSurface,
        ),
        brightness: spec.brightness,
        side: BorderSide(color: spec.colors.border),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: spec.colors.surface,
        contentTextStyle: themedTextTheme.bodyMedium?.copyWith(
          color: spec.colors.onSurface,
        ),
        actionTextColor: spec.colors.primary,
      ),
      extensions: [spec.colors],
    );
  }

  static TextTheme _applyFontConfig(TextTheme textTheme, MinimaThemeSpec spec) {
    if (spec.fontFamily == null && spec.fontFamilyFallback == null) {
      return textTheme;
    }

    return textTheme.apply(
      fontFamily: spec.fontFamily,
      fontFamilyFallback: spec.fontFamilyFallback,
    );
  }
}
