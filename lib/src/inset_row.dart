import 'package:flutter/widgets.dart';

import 'spaced_children.dart';

/// A row with outer padding and equal gaps between children.
///
/// The horizontal counterpart of `InsetColumn`. Takes all the width it is
/// given unless [mainAxisSize] is [MainAxisSize.min].
class InsetRow extends StatelessWidget {
  /// Creates a row with no outer padding or gaps unless specified.
  const InsetRow({
    super.key,
    this.padding = EdgeInsets.zero,
    this.gap = 0,
    this.separator,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    required this.children,
  }) : assert(gap >= 0 && gap < double.infinity);

  /// Space around the whole row. Directional insets follow text direction.
  final EdgeInsetsGeometry padding;

  /// Horizontal distance between adjacent children, in logical pixels.
  final double gap;

  /// A widget placed between adjacent children, such as a vertical divider.
  ///
  /// When set, [gap] is applied on both sides of it.
  final Widget? separator;

  /// How children are placed along the horizontal axis.
  final MainAxisAlignment mainAxisAlignment;

  /// Whether the row takes the width of its children or all the width it is
  /// given.
  final MainAxisSize mainAxisSize;

  /// How children are aligned vertically.
  final CrossAxisAlignment crossAxisAlignment;

  /// The vertical order used when [crossAxisAlignment] is start or end.
  final VerticalDirection verticalDirection;

  /// The baseline to align on when [crossAxisAlignment] is
  /// [CrossAxisAlignment.baseline].
  final TextBaseline? textBaseline;

  /// Widgets laid out from the start edge to the end edge.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: mainAxisAlignment,
        mainAxisSize: mainAxisSize,
        crossAxisAlignment: crossAxisAlignment,
        verticalDirection: verticalDirection,
        textBaseline: textBaseline,
        children: spacedChildren(
          children: children,
          axis: Axis.horizontal,
          gap: gap,
          separator: separator,
        ),
      ),
    );
  }
}
