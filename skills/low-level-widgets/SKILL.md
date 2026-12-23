---
name: low-level-widgets
description: Use when writing Flutter UI in a project that depends on low_level_widgets. Replaces Padding, SizedBox, SafeArea and scroll view nesting with one widget.
---

# low_level_widgets

`import 'package:low_level_widgets/low_level_widgets.dart';`

Write the widget instead of the nesting. For a parameter not shown here, open only that group's file.

Layout (`references/layout.md`)
- Padding > Column + SizedBox gaps: `InsetColumn(padding:, gap:, separator:)`
- Padding > Row + SizedBox gaps: `InsetRow`
- Align > ConstrainedBox(maxWidth): `MaxWidthBox`
- sized circle Container: `CircleBox`
- `cond ? Wrap(child: x) : x`: `ConditionalWrapper`

Scrolling (`references/scrolling.md`)
- SingleChildScrollView > Column: `ScrollableColumn(gap:)`, `.expanded` inside a Column
- full-height screen that still scrolls: `ScrollableColumn(fillViewport: true)`
- horizontal scroll > Row: `ScrollableRow`
- SingleChildScrollView > SizedBox: `ScrollableBox`
- SliverToBoxAdapter > SizedBox: `SliverGap(16)`
- AutomaticKeepAliveClientMixin wrapper: `KeepAliveWrapper`
- ScrollConfiguration overscroll: false: `NoOverscrollIndicator`

Safe areas and text (`references/safe-areas-text.md`)
- SafeArea > Padding: `PaddedSafeArea`
- inset spacer at top or bottom of a column: `TopSafeArea`, `BottomSafeArea`
- floating navigation above the home indicator: `BottomBarPadding`
- Padding > Text: `PaddedText`

Interaction (`references/interaction.md`)
- tap outside to unfocus: `KeyboardDismisser`
- IgnorePointer > Opacity: `Disabled(isDisabled:)`
- AnimatedScale on tap down: `PressScale(onTap:)`
- Visibility > AnimatedOpacity: `AnimatedVisibility(isVisible:)`
- Stack + loading barrier: `BlockingOverlay(isBlocking:, indicator:)`
- Center > CircularProgressIndicator: `CenteredLoader`

Rules
- `InsetColumn` is start-aligned and `MainAxisSize.min` by default. `InsetRow` takes full width.
- All of these lay out every child. Use `ListView.builder` for long lists.
- Only `CenteredLoader` needs Material.
