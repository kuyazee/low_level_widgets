import 'package:flutter/widgets.dart';

import 'spaced_children.dart';

/// A start-aligned column with outer padding and equal gaps between children.
///
/// Takes the height of its contents within the constraints from its parent.
class InsetColumn extends StatelessWidget {
  /// Creates a column with no outer padding or gaps unless specified.
  const InsetColumn({
    super.key,
    this.padding = EdgeInsets.zero,
    this.gap = 0,
    this.separator,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.min,
    required this.children,
  }) : assert(gap >= 0 && gap < double.infinity);

  /// Space around the whole column. Directional insets follow text direction.
  final EdgeInsetsGeometry padding;

  /// Vertical distance between adjacent children, in logical pixels.
  final double gap;

  /// A widget placed between adjacent children, such as a divider.
  ///
  /// When set, [gap] is applied on both sides of it.
  final Widget? separator;

  /// How children are placed along the vertical axis.
  final MainAxisAlignment mainAxisAlignment;

  /// How children are aligned horizontally.
  final CrossAxisAlignment crossAxisAlignment;

  /// Whether the column takes the height of its children or all the height
  /// it is given.
  final MainAxisSize mainAxisSize;

  /// Widgets laid out from top to bottom.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        mainAxisAlignment: mainAxisAlignment,
        mainAxisSize: mainAxisSize,
        crossAxisAlignment: crossAxisAlignment,
        children: spacedChildren(
          children: children,
          axis: Axis.vertical,
          gap: gap,
          separator: separator,
        ),
      ),
    );
  }
}
