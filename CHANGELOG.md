## 0.3.0

- Add `BottomBarPadding` for floating bars. It keeps the bar close to the iOS home indicator and above the full Android navigation area.
- Use `BottomBarPadding.insetsOf(context)` to leave room for the last item in a scroll view.

## 0.2.0

Layout:

- Add `InsetRow`: a row with outer padding and equal gaps between children.
- Add `separator`, `mainAxisAlignment`, `crossAxisAlignment` and `mainAxisSize` to `InsetColumn`.
- Add `MaxWidthBox`: limit a child to a maximum width.
- Add `CircleBox`: a fixed-size circle with a centered child.
- Add `ConditionalWrapper`: wrap a child only when a condition is true.

Scrolling:

- Add `ScrollableColumn`, with `gap`, an optional scrollbar, `ScrollableColumn.expanded` and `fillViewport`.
- Add `ScrollableRow`: a horizontally scrolling row with gaps.
- Add `ScrollableBox`: a fixed-size box that scrolls when the screen is smaller.
- Add `SliverGap`: space between slivers along the scroll direction.
- Add `KeepAliveWrapper`: keep a child's state in lazy lists and page views.
- Add `NoOverscrollIndicator`: remove the overscroll glow or stretch.

Safe areas and text:

- Add `PaddedSafeArea`, `TopSafeArea` and `BottomSafeArea`.
- Add `PaddedText`: a `Text` with padding.

Interaction and state:

- Add `KeyboardDismisser`: tap outside a text field to close the keyboard.
- Add `Disabled`: fade a child and block taps on it.
- Add `PressScale`: shrink a child while pressed.
- Add `AnimatedVisibility`: fade a child in or out and keep its state.
- Add `BlockingOverlay`: block input with a tinted barrier and an optional indicator.
- Add `CenteredLoader`: a centered `CircularProgressIndicator`.

Docs:

- Document every public member. `flutter analyze` now fails on a missing doc comment.
- Rewrite the README and the example app to cover every widget.
- Add pictures of every widget to the README, rendered from the widgets by `tool/readme_images_test.dart`.
- Ship an agent skill in `skills/low-level-widgets/` for AI coding agents.

## 0.1.2

- Keep the release checkout clean when Flutter reads the analyzer settings.

## 0.1.1

- Add a Flutter Column comparison and a screenshot of the `InsetColumn` example.

## 0.1.0

* Add `InsetColumn` for a start-aligned column with padding and gaps between children.
