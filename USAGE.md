# Minima Usage

This document explains how to use `minima` semantically in app code.

It is not just a token list. It shows:

- what each semantic key means
- which key to use for which UI surface
- what `MinimaThemes.build(...)` already applies by default
- what still needs explicit styling in your widgets

## Core Rule

Use semantic tokens by intent, not by raw color preference.

Font choice is also explicit:

- set `fontFamily` when your app has a primary typeface
- set `fontFamilyFallback` when you want Flutter to fall back through a known font list
- leave both unset if you want the platform default typography

Good:

- page background uses `background`
- text on page background uses `onBackground`
- surface containers use `surface`
- text on cards or panels uses `onSurface`
- primary call-to-action buttons use `buttonBackground` and `buttonForeground`
- borders and separators use `border`

Avoid:

- using `primary` for everything
- using `accent` as a general text color
- using `surface` as a border color

## Semantic Keys

### `primary`
Main brand/emphasis color.

Use for:

- primary highlights
- important active states
- text buttons by default in the built theme
- focused input borders through theme defaults

Do not use it as the main page background.

### `onPrimary`
Foreground color that sits on top of `primary`.

Use for:

- text/icons on a `primary` area

### `secondary`
Secondary visual surface or softer emphasis area.

Use for:

- subtle secondary blocks
- alternate chips or muted panels when appropriate

### `onSecondary`
Foreground color that sits on top of `secondary`.

Use for:

- text/icons on `secondary`

### `accent`
Accent/interactive effect color.

Default in `minima` is red-toned.

Use for:

- splash/highlight derived states
- selected chip tinting
- occasional accent treatments

Do not use it as the default text color across the app.

### `background`
Main app/page background.

Use for:

- scaffold backgrounds
- full-screen backgrounds
- neutral base layers

### `onBackground`
Main foreground color for anything placed directly on `background`.

Use for:

- page titles
- body text on page background
- icons directly on page background
- outlined button foreground in the default theme

### `surface`
Elevated or contained surface color.

Use for:

- cards
- sheets
- form fields
- containers that sit on top of the page background
- snackbars in the default theme

### `onSurface`
Foreground color for anything placed on `surface`.

Use for:

- card text
- form field text
- text/icons in raised panels
- snackbar content

### `buttonBackground`
Primary filled button background.

Use for:

- filled buttons
- elevated buttons
- primary CTA actions

### `buttonForeground`
Foreground color for anything placed on `buttonBackground`.

Use for:

- filled/elevated button text
- icons inside filled buttons

### `border`
Neutral border/divider color.

Use for:

- outlined buttons
- input borders
- card outlines
- section separators
- dividers

### `success`
Success semantic state color.

Use for:

- success badges
- success banners
- positive indicators

### `warning`
Warning semantic state color.

Use for:

- warnings
- pending/attention states

### `error`
Error semantic state color.

Use for:

- destructive states
- error borders
- error messages

### `info`
Informational neutral/support color.

Use for:

- low-emphasis informational UI
- muted indicators
- helper treatments

## Default Fallback Palette

The built-in fallback palette is shadcn-neutral inspired.

### Light

- `primary`: `#171717`
- `onPrimary`: `#FFFFFF`
- `secondary`: `#F5F5F5`
- `onSecondary`: `#171717`
- `accent`: `#DC2626`
- `background`: `#FFFFFF`
- `onBackground`: `#0A0A0A`
- `surface`: `#FFFFFF`
- `onSurface`: `#0A0A0A`
- `buttonBackground`: `#171717`
- `buttonForeground`: `#FFFFFF`
- `border`: `#E5E5E5`
- `success`: `#16A34A`
- `warning`: `#D97706`
- `error`: `#DC2626`
- `info`: `#525252`

### Dark

- `primary`: `#FAFAFA`
- `onPrimary`: `#0A0A0A`
- `secondary`: `#262626`
- `onSecondary`: `#FAFAFA`
- `accent`: `#EF4444`
- `background`: `#0A0A0A`
- `onBackground`: `#FAFAFA`
- `surface`: `#0A0A0A`
- `onSurface`: `#FAFAFA`
- `buttonBackground`: `#FAFAFA`
- `buttonForeground`: `#0A0A0A`
- `border`: `#262626`
- `success`: `#4ADE80`
- `warning`: `#F59E0B`
- `error`: `#F87171`
- `info`: `#A3A3A3`

## What The Theme Applies By Default

`MinimaThemes.build(...)` already maps semantic tokens into `ThemeData`.

### ColorScheme mapping

These are set automatically:

- `colorScheme.primary` = `primary`
- `colorScheme.onPrimary` = `onPrimary`
- `colorScheme.secondary` = `secondary`
- `colorScheme.onSecondary` = `onSecondary`
- `colorScheme.error` = `error`
- `colorScheme.onError` = `onPrimary`
- `colorScheme.surface` = `surface`
- `colorScheme.onSurface` = `onSurface`

### Global backgrounds

These are set automatically:

- `scaffoldBackgroundColor` = `background`
- `canvasColor` = `background`

This means:

- `Scaffold` uses `background` by default
- many Material canvases inherit the background tone

### Global neutrals and states

These are set automatically:

- `dividerColor` = `border`
- `disabledColor` = `border`
- `splashColor` = `accent` with reduced alpha
- `highlightColor` = `accent` with reduced alpha

### AppBar

Applied automatically:

- `AppBar.backgroundColor` = `background`
- `AppBar.foregroundColor` = `onBackground`
- `AppBar.elevation` = `0`

### Cards

Applied automatically for `Card` widgets:

- `Card.color` = `surface`
- `Card.surfaceTintColor` = `surface`

Important:

- plain `Container` does not automatically become `surface`
- only `Card` gets this default automatically

### Inputs

Applied automatically:

- `filled` = `true`
- `fillColor` = `surface`
- `iconColor` = `secondary`
- `prefixIconColor` = `secondary`
- `suffixIconColor` = `secondary`
- enabled border = `border`
- focused border = `primary`
- error border = `error`
- focused error border = `error`

### Filled buttons

Applied automatically:

- `ElevatedButton.backgroundColor` = `buttonBackground`
- `ElevatedButton.foregroundColor` = `buttonForeground`
- `FilledButton.backgroundColor` = `buttonBackground`
- `FilledButton.foregroundColor` = `buttonForeground`

### Outlined buttons

Applied automatically:

- `OutlinedButton.foregroundColor` = `onBackground`
- `OutlinedButton.backgroundColor` = `background`
- `OutlinedButton.side` = `border`

### Text buttons

Applied automatically:

- `TextButton.foregroundColor` = `primary`

### Chips

Applied automatically:

- `backgroundColor` = `surface`
- `disabledColor` = `border`
- `selectedColor` = `accent` with alpha
- `secondarySelectedColor` = `secondary` with alpha
- label text color = `onSurface`
- side = `border`

### Snackbars

Applied automatically:

- `SnackBar.backgroundColor` = `surface`
- snackbar content text = `onSurface`
- snackbar action color = `primary`

### Theme extension

The semantic tokens are also attached as a `ThemeExtension`.

Use:

```dart
final palette = context.minimaColors;
```

## What Is Not Applied Automatically

These still need explicit usage in your app code:

- `Container.color`
- `BoxDecoration.color`
- custom borders in arbitrary widgets
- text colors in plain `Text` widgets when you want guaranteed semantic control
- custom banners, alerts, empty states, badges, pills
- success/warning/error/info surfaces

Important practical rule:

- `Scaffold` and `Card` get meaningful defaults
- plain `Container` does not
- plain `Text` may inherit theme text styles, but if semantic correctness matters, set the color explicitly using `onBackground` or `onSurface`

## Recommended Usage Patterns

### Full page

```dart
final palette = context.minimaColors;

Scaffold(
  backgroundColor: palette.background,
  appBar: AppBar(
    title: Text(
      'Settings',
      style: context.textTheme.titleLarge?.copyWith(
        color: palette.onBackground,
      ),
    ),
  ),
)
```

### Card-like container

```dart
final palette = context.minimaColors;

Container(
  decoration: BoxDecoration(
    color: palette.surface,
    border: Border.all(color: palette.border),
    borderRadius: BorderRadius.circular(12),
  ),
  child: Text(
    'Profile section',
    style: context.textTheme.bodyMedium?.copyWith(
      color: palette.onSurface,
    ),
  ),
)
```

### Primary action

Use filled or elevated button defaults, or mirror them manually.

```dart
FilledButton(
  onPressed: () {},
  child: const Text('Save'),
)
```

Manual equivalent:

```dart
final palette = context.minimaColors;

Container(
  color: palette.buttonBackground,
  child: Text(
    'Save',
    style: TextStyle(color: palette.buttonForeground),
  ),
)
```

### Secondary action

Use an outlined button.

```dart
OutlinedButton(
  onPressed: () {},
  child: const Text('Cancel'),
)
```

### Status colors

```dart
final palette = context.minimaColors;

Color success = palette.success;
Color warning = palette.warning;
Color error = palette.error;
Color info = palette.info;
```

Use these for semantic states, not `primary`.

## Quick Intent Map

Use this when you need a fast decision:

- page background -> `background`
- page text/icons -> `onBackground`
- cards/panels/sheets -> `surface`
- text on cards/panels -> `onSurface`
- filled button background -> `buttonBackground`
- filled button text -> `buttonForeground`
- outlined borders/dividers -> `border`
- text button action color -> `primary`
- focus emphasis -> `primary`
- accent interaction tint -> `accent`
- success state -> `success`
- warning state -> `warning`
- destructive state -> `error`
- muted/support info -> `info`

## Should You Rely On Defaults Or Set Them Explicitly?

Use both approaches intentionally.

Rely on defaults for:

- `Scaffold`
- `AppBar`
- `Card`
- `FilledButton`
- `ElevatedButton`
- `OutlinedButton`
- `TextButton`
- `TextField`/input decoration
- `SnackBar`
- `Chip`

Set explicitly for:

- `Container`
- `BoxDecoration`
- custom composed components
- manual text color where semantic clarity matters
- status surfaces and banners

## Summary

If you want consistency:

- use `background` and `onBackground` for page-level UI
- use `surface` and `onSurface` for contained UI
- use `buttonBackground` and `buttonForeground` for primary button actions
- use `border` for outlines and separators
- use `success`, `warning`, `error`, and `info` only for semantic states
- use `accent` for interaction tinting, not general layout color

When in doubt:

```dart
final palette = context.minimaColors;
```

and choose the token by semantic role, not by visual similarity.
