# Safe areas and text

Defaults shown after `=`. Required parameters have no default.

```dart
PaddedSafeArea({left = true, top = true, right = true, bottom = true,
  minimum = EdgeInsets.zero, maintainBottomViewPadding = false,
  required EdgeInsetsGeometry padding, required Widget child})

TopSafeArea({minimum = 0})
BottomSafeArea({minimum = 20})
BottomBarPadding({minimum = 4, TargetPlatform? platform, required Widget child})

PaddedText(String data, {required EdgeInsetsGeometry padding,
  style, strutStyle, textAlign, textDirection, locale, softWrap, overflow,
  textScaler, maxLines, semanticsLabel, textWidthBasis, textHeightBehavior})
```

- Wrap a floating bottom bar in `BottomBarPadding` to keep it close to the iOS home indicator. Use `BottomBarPadding.insetsOf(context).bottom` to size the gap below the last list item.
- `TopSafeArea` and `BottomSafeArea` are empty spacers, not wrappers. Put them first or last in a column.
- `BottomSafeArea` is at least 20 tall by default. Pass `minimum: 0` for the bare inset.
- `PaddedSafeArea` adds `padding` inside the system insets.
- `PaddedText` takes `textScaler`, not the deprecated `textScaleFactor`.
