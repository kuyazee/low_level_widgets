import 'package:flutter/widgets.dart';

import 'spaced_children.dart';

/// A [Row] inside a horizontal [SingleChildScrollView].
///
/// Use it for a short strip of chips or cards. Build a long list with
/// `ListView.builder` and `scrollDirection: Axis.horizontal` instead, since
/// this widget lays out every child.
class ScrollableRow extends StatelessWidget {
  /// Creates a horizontally scrolling row.
  const ScrollableRow({
    super.key,
    this.padding,
    this.gap = 0,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.physics,
    this.controller,
    this.clipBehavior = Clip.hardEdge,
    required this.children,
  }) : assert(gap >= 0 && gap < double.infinity);

  /// Space inside the scroll view, around the row.
  ///
  /// Horizontal padding scrolls with the content, so the first and last
  /// children line up with the rest of the screen.
  final EdgeInsetsGeometry? padding;

  /// Horizontal distance between adjacent children, in logical pixels.
  final double gap;

  /// How children are aligned vertically.
  final CrossAxisAlignment crossAxisAlignment;

  /// How the scroll view responds to user input.
  final ScrollPhysics? physics;

  /// Controls the scroll position.
  final ScrollController? controller;

  /// How content past the edges is clipped. Use [Clip.none] to let shadows
  /// show outside the row.
  final Clip clipBehavior;

  /// Widgets laid out from the start edge to the end edge.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      physics: physics,
      controller: controller,
      clipBehavior: clipBehavior,
      child: Row(
        crossAxisAlignment: crossAxisAlignment,
        children: spacedChildren(
          children: children,
          axis: Axis.horizontal,
          gap: gap,
        ),
      ),
    );
  }
}
