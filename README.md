# low_level_widgets

Small Flutter widgets that replace repetitive Padding, SizedBox, SingleChildScrollView and SafeArea nesting.

[![pub package](https://img.shields.io/pub/v/low_level_widgets.svg)](https://pub.dev/packages/low_level_widgets)
[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue)](LICENSE)

## Quick start

Install the package:

```sh
flutter pub add low_level_widgets
```

Build a padded column with equal gaps:

```dart
import 'package:flutter/widgets.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

const shoppingList = InsetColumn(
  padding: EdgeInsets.all(16),
  gap: 8,
  children: [Text('Shopping list'), Text('Milk'), Text('Tea')],
);
```

The same layout with standard Flutter widgets:

```dart
const shoppingList = Padding(
  padding: EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Shopping list'),
      SizedBox(height: 8),
      Text('Milk'),
      SizedBox(height: 8),
      Text('Tea'),
    ],
  ),
);
```

## Usage

### Examples

Add a separator between items in an `InsetColumn`:

```dart
const settings = InsetColumn(
  gap: 12,
  separator: Divider(height: 1),
  children: [Text('Account'), Text('Notifications'), Text('Privacy')],
);
```

Fill the viewport when content is short, while letting taller content scroll:

```dart
ScrollableColumn(
  fillViewport: true,
  padding: const EdgeInsets.all(24),
  children: [
    const Text('Welcome'),
    const Spacer(),
    FilledButton(onPressed: onStart, child: const Text('Get started')),
    const BottomSafeArea(),
  ],
)
```

Block input over a form while saving:

```dart
BlockingOverlay(
  isBlocking: isSaving,
  indicator: const CenteredLoader(size: 32),
  child: form,
)
```

Wrap a child only when a condition is true:

```dart
ConditionalWrapper(
  condition: isTappable,
  wrapper: (context, child) => GestureDetector(onTap: onTap, child: child),
  child: const Text('Open'),
)
```

### Layout

![Layout widgets](screenshots/layout.png)

| Widget | What it does |
| --- | --- |
| `InsetColumn` | Column with outer padding, equal gaps, and an optional separator between children. Start-aligned and as tall as its children by default. |
| `InsetRow` | Row with outer padding, equal gaps, and an optional separator. |
| `MaxWidthBox` | Limits a child to a maximum width and aligns it (top center by default). For tablets, desktop and web. |
| `CircleBox` | Fixed-size filled circle with a centered child, clipped to the circle, with an optional border. |
| `ConditionalWrapper` | Wraps a child with a builder only when a condition is true, with an optional fallback builder. |

### Scrolling

![Scrolling widgets](screenshots/scrolling.png)

| Widget | What it does |
| --- | --- |
| `ScrollableColumn` | Column in a `SingleChildScrollView`, with `gap`, `padding` and an optional always-visible scrollbar. `ScrollableColumn.expanded` fills a parent `Column`. `fillViewport` makes `Spacer` and `spaceBetween` work while long content still scrolls. |
| `ScrollableRow` | Horizontal `SingleChildScrollView` with a `Row`, `gap` and `padding` that scrolls with the content. |
| `ScrollableBox` | Fixed-size `SizedBox` inside a `SingleChildScrollView`. |
| `SliverGap` | Empty space between slivers in a `CustomScrollView`. Follows the scroll direction. |
| `KeepAliveWrapper` | Keeps a child's state when it scrolls out of a lazy list or `PageView`. |
| `NoOverscrollIndicator` | Removes the overscroll glow or stretch below it. |

### Safe areas and text

![Safe area and text widgets](screenshots/safe_areas.png)

| Widget | What it does |
| --- | --- |
| `PaddedSafeArea` | `SafeArea` plus padding inside it. |
| `TopSafeArea` | Empty widget as tall as the top inset, with an optional minimum. |
| `BottomSafeArea` | Empty widget as tall as the bottom inset, minimum 20 by default. |
| `PaddedText` | `Text` with padding. Takes the same arguments as `Text`. |

### Interaction and state

![Interaction and state widgets](screenshots/interaction.png)

| Widget | What it does |
| --- | --- |
| `KeyboardDismisser` | Closes the keyboard when you tap outside a text field. |
| `Disabled` | Fades a child and blocks taps while disabled. |
| `PressScale` | Shrinks a child slightly while pressed, then calls `onTap` without showing a ripple. |
| `AnimatedVisibility` | Fades a child in and out and keeps its state while hidden. |
| `BlockingOverlay` | Shows a tinted barrier over a child that blocks input while a flag is true, with an optional centered indicator. |
| `CenteredLoader` | Centers a `CircularProgressIndicator` in its space, with optional size, stroke width and color. |

## Use with AI coding agents

The package ships an agent skill in `skills/low-level-widgets/`. It tells a coding agent which widget replaces which nesting, so the agent writes `InsetColumn` instead of `Padding` > `Column` with `SizedBox` gaps.

`SKILL.md` is under 500 tokens. Parameter details sit in four files under `references/`, and the agent opens only the one for the widget group it needs.

To add it to a Claude Code project, copy the folder into `.claude/skills/`. Other agents that read the Agent Skills format use their own skills folder.

```sh
mkdir -p .claude/skills
cp -r ~/.pub-cache/hosted/pub.dev/low_level_widgets-0.2.0/skills/low-level-widgets .claude/skills/
```

That path is the default pub cache on macOS and Linux. The folder is also in the GitHub repository.

## Platform support

Requires Flutter 3.24 or later and Dart 3.5 or later. Works wherever Flutter widgets run.

## Limits

- `InsetColumn`, `InsetRow`, `ScrollableColumn` and `ScrollableRow` lay out every child. Use `ListView.builder` for long lists.
- `fillViewport` measures children with `IntrinsicHeight`, so keep that column short. It has no effect when the parent gives unbounded height.
- `CenteredLoader` imports Material. Every other widget only needs `package:flutter/widgets.dart`.
- `SliverGap` has the same name as a widget in the `gap` package. If you use both, hide one: `import 'package:gap/gap.dart' hide SliverGap;`

## Contributing

Run these from the package directory:

```sh
flutter pub get
(cd example && flutter pub get)
dart format --output=none --set-exit-if-changed lib test example/lib
flutter analyze
flutter test
```

Every public member needs a doc comment; `flutter analyze` fails without one.

To run the example app in Chrome:

```sh
cd example
flutter run -d chrome
```

## Licence

MIT. See [LICENSE](LICENSE).
