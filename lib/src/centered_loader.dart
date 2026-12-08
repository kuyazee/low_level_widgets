import 'package:flutter/material.dart';

/// A [CircularProgressIndicator] centered in the space it is given.
///
/// Replaces `Center(child: CircularProgressIndicator())` for full-screen and
/// in-card loading states.
class CenteredLoader extends StatelessWidget {
  /// Creates a centered progress indicator.
  const CenteredLoader({
    super.key,
    this.size,
    this.strokeWidth = 4,
    this.color,
  }) : assert(size == null || size > 0);

  /// The width and height of the indicator. Null uses the Material default.
  final double? size;

  /// The width of the indicator's line, in logical pixels.
  final double strokeWidth;

  /// The indicator color. Null uses the theme's primary color.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final indicator = CircularProgressIndicator(
      strokeWidth: strokeWidth,
      color: color,
    );
    return Center(
      child: size == null
          ? indicator
          : SizedBox.square(dimension: size, child: indicator),
    );
  }
}
