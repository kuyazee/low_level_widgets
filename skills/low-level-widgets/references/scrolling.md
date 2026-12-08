# Scrolling

Defaults shown after `=`. Required parameters have no default.

```dart
ScrollableColumn({EdgeInsetsGeometry? padding, gap = 0, fillViewport = false,
  hasScrollBar = false, mainAxisAlignment = start, mainAxisSize = max,
  crossAxisAlignment = center, TextDirection? textDirection,
  verticalDirection = down, TextBaseline? textBaseline,
  ScrollPhysics? physics, ScrollController? controller,
  Color? scrollbarThumbColor, Color? scrollbarTrackColor,
  children = const []})
ScrollableColumn.expanded({...same})   // wrapped in Expanded

ScrollableRow({EdgeInsetsGeometry? padding, gap = 0,
  crossAxisAlignment = center, ScrollPhysics? physics,
  ScrollController? controller, clipBehavior = Clip.hardEdge,
  required List<Widget> children})

ScrollableBox({double? height, double? width, required Widget? child})

SliverGap(double extent)   // positional

KeepAliveWrapper({keepAlive = true, required Widget child})

NoOverscrollIndicator({required Widget child})
```

- `fillViewport: true` lets `Spacer` and `MainAxisAlignment.spaceBetween` work. It uses `IntrinsicHeight`, so keep the column short. No effect under unbounded height.
- `hasScrollBar: true` needs a `controller` unless a `PrimaryScrollController` is above it.
- Use `.expanded` only inside a `Column` or `Flex`.
- `ScrollableRow` padding scrolls with the content. Use `Clip.none` to show shadows past the edge.
- `SliverGap` runs along the scroll direction. It clashes with the `gap` package: `import 'package:gap/gap.dart' hide SliverGap;`
