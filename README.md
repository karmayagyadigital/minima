# minima

`minima` is a Flutter theme package built around semantic color tokens and configurable light/dark theme specs.

## Features

- persisted theme mode with `SharedPreferences`
- semantic theme tokens via `MinimaColors`
- configurable light and dark theme specs with `MinimaThemeSpec`
- generated `ThemeData` with sensible Material defaults
- shadcn-style neutral fallback palette for light and dark mode
- context helpers for theme access

## Install

Add `minima` as a Git dependency:

```yaml
dependencies:
  flutter:
    sdk: flutter
  minima:
    git:
      url: https://github.com/karmayagyadigital/minima.git
```

## Quick Start

```dart
import 'package:flutter/material.dart';
import 'package:minima/minima.dart';

final minimaThemeController = MinimaThemeController(
  preferenceKey: 'app_theme_mode',
);

final appThemes = MinimaThemes.fromSpecs(
  light: const MinimaThemeSpec(
    brightness: Brightness.light,
    colors: MinimaColors.fallbackLight,
  ),
  dark: const MinimaThemeSpec(
    brightness: Brightness.dark,
    colors: MinimaColors.fallbackDark,
  ),
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await minimaThemeController.initialize();
  runApp(const AppPage());
}

class AppPage extends StatelessWidget {
  const AppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: minimaThemeController.themeModeListenable,
      builder: (context, themeMode, _) {
        return MaterialApp(
          theme: appThemes.light,
          darkTheme: appThemes.dark,
          themeMode: themeMode,
          home: const HomePage(),
        );
      },
    );
  }
}
```

## Defaults

Fallback palette:

- light: white background, near-black foreground, soft gray borders
- dark: near-black background, near-white foreground, dark gray borders
- accent: red-toned by default

Use these defaults with:

```dart
MinimaColors.fallbackLight
MinimaColors.fallbackDark
```

## Theme Access

```dart
final palette = context.minimaColors;
final theme = context.theme;
final colors = context.colors;
final textTheme = context.textTheme;
```

## Theme Mode Control

```dart
await minimaThemeController.setThemeMode(ThemeMode.light);
await minimaThemeController.setThemeMode(ThemeMode.dark);
await minimaThemeController.setThemeMode(ThemeMode.system);
await minimaThemeController.toggleThemeMode();
```

## Semantic Tokens

`MinimaColors` includes:

- `primary`
- `onPrimary`
- `secondary`
- `onSecondary`
- `accent`
- `background`
- `onBackground`
- `surface`
- `onSurface`
- `buttonBackground`
- `buttonForeground`
- `border`
- `success`
- `warning`
- `error`
- `info`

## Detailed Usage

See [USAGE.md](./USAGE.md) for:

- semantic token meaning
- auto-applied theme mappings
- explicit vs inherited styling rules
- default fallback hex values
- recommended widget usage patterns

## Custom Theme Specs

```dart
final appThemes = MinimaThemes.fromSpecs(
  light: const MinimaThemeSpec(
    brightness: Brightness.light,
    fontFamily: 'Sora',
    fontFamilyFallback: const ['Inter', 'Roboto'],
    colors: MinimaColors.fallbackLight,
  ),
  dark: const MinimaThemeSpec(
    brightness: Brightness.dark,
    fontFamily: 'Sora',
    fontFamilyFallback: const ['Inter', 'Roboto'],
    colors: MinimaColors.fallbackDark,
  ),
);
```

For full custom branding, create your own `MinimaColors` object and pass it through `MinimaThemeSpec`.

To derive a variant from an existing spec or palette, use `copyWith`:

```dart
final darkVariant = MinimaThemes.defaultDarkSpec.copyWith(
  colors: MinimaThemes.defaultDarkSpec.colors.copyWith(
    accent: const Color(0xFF2563EB),
  ),
);
```
