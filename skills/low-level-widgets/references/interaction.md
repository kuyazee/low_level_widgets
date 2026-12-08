# Interaction and state

Defaults shown after `=`. Required parameters have no default.

```dart
KeyboardDismisser({VoidCallback? onDismiss, required Widget child})

Disabled({required bool isDisabled, opacity = 0.4, required Widget child})

PressScale({required VoidCallback? onTap, scale = 0.96,
  duration = 100ms, curve = Curves.easeOut, required Widget child})

AnimatedVisibility({required bool isVisible, duration = 500ms,
  curve = Curves.fastOutSlowIn, required Widget child})

BlockingOverlay({required bool isBlocking, Widget? indicator,
  barrierColor = Color(0x4D000000), required Widget child})

CenteredLoader({double? size, strokeWidth = 4, Color? color})   // Material
```

- Wrap a whole screen body with `KeyboardDismisser`. Taps a child handles do not reach it.
- `PressScale(onTap: null)` turns the effect and the tap off. It has no ripple; use `InkWell` when you want one.
- A hidden `AnimatedVisibility` child takes no space but stays mounted.
- Pass your design system's spinner as `BlockingOverlay.indicator`, or `CenteredLoader()`.
