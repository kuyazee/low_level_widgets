import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'spaced_children.dart';

/// A [Column] inside a [SingleChildScrollView], with an optional scrollbar.
///
/// Use [ScrollableColumn.expanded] when the scroll area should fill the
/// remaining space of a parent [Column] or [Flex].
class ScrollableColumn extends StatelessWidget {
  /// Creates a vertically scrolling column.
  const ScrollableColumn({
    super.key,
    this.padding,
    this.gap = 0,
    this.fillViewport = false,
    this.hasScrollBar = false,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    this.physics,
    this.controller,
    this.scrollbarThumbColor,
    this.scrollbarTrackColor,
    this.children = const <Widget>[],
  })  : isExpanded = false,
        assert(gap >= 0 && gap < double.infinity);

  /// Creates a vertically scrolling column wrapped in [Expanded].
  const ScrollableColumn.expanded({
    super.key,
    this.padding,
    this.gap = 0,
    this.fillViewport = false,
    this.hasScrollBar = false,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    this.physics,
    this.controller,
    this.scrollbarThumbColor,
    this.scrollbarTrackColor,
    this.children = const <Widget>[],
  })  : isExpanded = true,
        assert(gap >= 0 && gap < double.infinity);

  /// Whether this widget is wrapped in [Expanded].
  final bool isExpanded;

  /// Space inside the scroll view, around the column.
  final EdgeInsetsGeometry? padding;

  /// Vertical distance between adjacent children, in logical pixels.
  final double gap;

  /// Whether the column is at least as tall as the visible area.
  ///
  /// Turn this on to push content apart with [MainAxisAlignment.spaceBetween]
  /// or a `Spacer`, while still scrolling when the content is taller than
  /// the screen. It measures children with [IntrinsicHeight], so keep the
  /// column short. Has no effect when the parent gives unbounded height.
  final bool fillViewport;

  /// Whether to show an always-visible scrollbar.
  final bool hasScrollBar;

  /// How children are placed along the vertical axis.
  final MainAxisAlignment mainAxisAlignment;

  /// Whether the column takes the height of its children or all the height
  /// it is given.
  final MainAxisSize mainAxisSize;

  /// How children are aligned horizontally.
  final CrossAxisAlignment crossAxisAlignment;

  /// The horizontal order used to resolve start and end alignment.
  final TextDirection? textDirection;

  /// The order in which children are laid out vertically.
  final VerticalDirection verticalDirection;

  /// The baseline to align on when [crossAxisAlignment] is
  /// [CrossAxisAlignment.baseline].
  final TextBaseline? textBaseline;

  /// How the scroll view responds to user input.
  final ScrollPhysics? physics;

  /// Controls the scroll position. The scrollbar uses it too.
  final ScrollController? controller;

  /// Thumb color of the scrollbar when [hasScrollBar] is true.
  final Color? scrollbarThumbColor;

  /// Track color of the scrollbar when [hasScrollBar] is true.
  final Color? scrollbarTrackColor;

  /// Widgets laid out from top to bottom.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    Widget body = fillViewport
        ? LayoutBuilder(
            builder: (context, constraints) {
              if (!constraints.hasBoundedHeight) {
                return _scrollView(_column());
              }
              final inset = padding?.resolve(Directionality.maybeOf(context));
              final minHeight =
                  math.max(0.0, constraints.maxHeight - (inset?.vertical ?? 0));
              return _scrollView(
                ConstrainedBox(
                  constraints: BoxConstraints(minHeight: minHeight),
                  child: IntrinsicHeight(child: _column()),
                ),
              );
            },
          )
        : _scrollView(_column());

    if (hasScrollBar) {
      body = RawScrollbar(
        controller: controller,
        interactive: true,
        thumbVisibility: true,
        trackVisibility: true,
        thickness: 8,
        thumbColor: scrollbarThumbColor,
        trackColor: scrollbarTrackColor,
        child: body,
      );
    }

    return isExpanded ? Expanded(child: body) : body;
  }

  Widget _scrollView(Widget child) {
    return SingleChildScrollView(
      physics: physics,
      controller: controller,
      padding: padding,
      child: child,
    );
  }

  Widget _column() {
    return Column(
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      crossAxisAlignment: crossAxisAlignment,
      textDirection: textDirection,
      verticalDirection: verticalDirection,
      textBaseline: textBaseline,
      children: spacedChildren(
        children: children,
        axis: Axis.vertical,
        gap: gap,
      ),
    );
  }
}
