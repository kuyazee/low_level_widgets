import 'package:flutter/widgets.dart';

/// Limits a child to [maxWidth] and aligns it inside the space it is given.
///
/// Keeps forms and text readable on tablets, desktops and the web, where a
/// full-width layout stretches too far.
class MaxWidthBox extends StatelessWidget {
  /// Creates a box that is at most [maxWidth] wide.
  const MaxWidthBox({
    super.key,
    required this.maxWidth,
    this.alignment = Alignment.topCenter,
    required this.child,
  }) : assert(maxWidth >= 0);

  /// The largest width the child may take, in logical pixels.
  final double maxWidth;

  /// Where the child sits when the space is wider than [maxWidth].
  final AlignmentGeometry alignment;

  /// The widget to limit.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
