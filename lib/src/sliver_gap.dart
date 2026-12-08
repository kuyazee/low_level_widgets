import 'package:flutter/widgets.dart';

/// Empty space between slivers in a [CustomScrollView].
///
/// Replaces `SliverToBoxAdapter(child: SizedBox(height: ...))`. The space
/// runs along the scroll direction, so it works in horizontal scroll views
/// too.
class SliverGap extends StatelessWidget {
  /// Creates [extent] logical pixels of space along the scroll direction.
  const SliverGap(this.extent, {super.key})
      : assert(extent >= 0 && extent < double.infinity);

  /// The size of the space along the scroll direction, in logical pixels.
  final double extent;

  @override
  Widget build(BuildContext context) {
    final axis = Scrollable.maybeOf(context)?.axisDirection;
    final isHorizontal =
        axis == AxisDirection.left || axis == AxisDirection.right;
    return SliverToBoxAdapter(
      child: isHorizontal ? SizedBox(width: extent) : SizedBox(height: extent),
    );
  }
}
