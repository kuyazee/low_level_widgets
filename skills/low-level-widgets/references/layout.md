# Layout

Defaults shown after `=`. Required parameters have no default.

```dart
InsetColumn({padding = EdgeInsets.zero, gap = 0, Widget? separator,
  mainAxisAlignment = start, crossAxisAlignment = start,
  mainAxisSize = MainAxisSize.min, required List<Widget> children})

InsetRow({padding = EdgeInsets.zero, gap = 0, Widget? separator,
  mainAxisAlignment = start, mainAxisSize = MainAxisSize.max,
  crossAxisAlignment = center, verticalDirection = down,
  TextBaseline? textBaseline, required List<Widget> children})

MaxWidthBox({required double maxWidth, alignment = Alignment.topCenter,
  required Widget child})

CircleBox({required double size, Color? color, BoxBorder? border, Widget? child})

ConditionalWrapper({required bool condition,
  required Widget Function(BuildContext, Widget child) wrapper,
  Widget Function(BuildContext, Widget child)? fallback,
  required Widget child})
```

- `separator` sits between children with `gap` on both sides of it. A keyed separator is safe.
- Use `InsetColumn(mainAxisSize: MainAxisSize.max, crossAxisAlignment: CrossAxisAlignment.stretch)` for a full-height, full-width column.
- `CircleBox` clips its child to the circle.
