## 0.2.0

- Add `InsetRow`: a row with outer padding and equal gaps between children.
- Add `AnimatedVisibility`: fade a child in or out while keeping its state alive.
- Add `BottomSafeArea`: a zero-size widget that reserves the bottom safe-area inset.
- Add `KeyboardDismisser`: tap outside a text field to dismiss the keyboard.
- Add `PaddedSafeArea`: a SafeArea with an inner Padding in one widget.
- Add `PaddedText`: a Text wrapped in Padding.
- Add `ScrollableBox`: a SingleChildScrollView wrapping a SizedBox.
- Add `ScrollableColumn`: a Column inside a SingleChildScrollView with optional scrollbar.
- Add `crossAxisAlignment` and `mainAxisSize` parameters to `InsetColumn`.
- Move widget source files to `lib/src/` and re-export from the barrel.

## 0.1.2

- Keep the release checkout clean when Flutter reads the analyzer settings.

## 0.1.1

- Add a Flutter Column comparison and a screenshot of the `InsetColumn` example.

## 0.1.0

* Add `InsetColumn` for a start-aligned column with padding and gaps between children.
