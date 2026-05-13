import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:minima/minima.dart';

void main() {
  test('exports package api', () {
    expect(MinimaColors, isNotNull);
    expect(MinimaThemeController, isNotNull);
  });

  test('builds themes with explicit font configuration', () {
    const spec = MinimaThemeSpec(
      brightness: Brightness.light,
      fontFamily: 'Sora',
      fontFamilyFallback: ['Inter', 'Roboto'],
      colors: MinimaColors.fallbackLight,
    );

    final theme = MinimaThemes.build(spec);

    expect(theme.textTheme.bodyMedium?.fontFamily, 'Sora');
    expect(theme.textTheme.bodyMedium?.fontFamilyFallback, ['Inter', 'Roboto']);
  });

  test('default themes do not inject a font family', () {
    expect(MinimaThemes.defaultLightSpec.fontFamily, isNull);
    expect(MinimaThemes.defaultDarkSpec.fontFamily, isNull);
    expect(MinimaThemes.light.textTheme.bodyMedium?.fontFamily, isNot('RedditSans'));
    expect(MinimaThemes.dark.textTheme.bodyMedium?.fontFamily, isNot('RedditSans'));
  });

  test('copyWith lets you override only selected theme spec fields', () {
    const baseSpec = MinimaThemeSpec(
      brightness: Brightness.light,
      colors: MinimaColors.fallbackLight,
      fontFamily: 'Sora',
      fontFamilyFallback: ['Inter', 'Roboto'],
    );

    final copied = baseSpec.copyWith(
      colors: MinimaColors.fallbackDark.copyWith(
        accent: const Color(0xFF123456),
      ),
      fontFamilyFallback: const ['Noto Sans'],
    );

    expect(copied.brightness, Brightness.light);
    expect(copied.fontFamily, 'Sora');
    expect(copied.fontFamilyFallback, ['Noto Sans']);
    expect(copied.colors.accent, const Color(0xFF123456));
    expect(copied.colors.background, MinimaColors.fallbackDark.background);
  });

  test('copyWith can clear nullable theme spec fields', () {
    const baseSpec = MinimaThemeSpec(
      brightness: Brightness.light,
      colors: MinimaColors.fallbackLight,
      fontFamily: 'Sora',
      fontFamilyFallback: ['Inter', 'Roboto'],
    );

    final cleared = baseSpec.copyWith(
      fontFamily: null,
      fontFamilyFallback: null,
      textTheme: null,
    );

    expect(cleared.fontFamily, isNull);
    expect(cleared.fontFamilyFallback, isNull);
    expect(cleared.textTheme, isNull);
  });
}
