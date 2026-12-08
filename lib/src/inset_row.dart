import 'package:flutter/widgets.dart';

/// A row with outer padding and equal gaps between children.
///
/// The row counterpart of [InsetColumn].
class InsetRow extends StatelessWidget {
  /// Creates a row with no outer padding or gaps unless specified.
  const InsetRow({
    super.key,
    this.padding = EdgeInsets.zero,
    this.gap = 0,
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

  /// How children are placed along the main axis.
  final MainAxisAlignment mainAxisAlignment;

  /// How much horizontal space the row should occupy.
  final MainAxisSize mainAxisSize;

  /// How children are aligned on the cross axis.
  final CrossAxisAlignment crossAxisAlignment;

  /// The order in which children are laid out vertically.
  final VerticalDirection verticalDirection;

  /// The baseline to use when [crossAxisAlignment] is [CrossAxisAlignment.baseline].
  final TextBaseline? textBaseline;

  /// Widgets laid out from start to end.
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
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0 && gap > 0) SizedBox(width: gap),
            children[i],
          ],
        ],
      ),
    );
  }
}
