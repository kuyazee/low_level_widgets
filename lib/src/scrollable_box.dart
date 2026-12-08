import 'package:flutter/widgets.dart';

/// A [SizedBox] inside a vertical [SingleChildScrollView].
///
/// Gives a child a fixed size and lets it scroll when the screen is smaller
/// than that size, for example a fixed-height form on a short phone.
class ScrollableBox extends StatelessWidget {
  /// Creates a scroll view around a box of [width] by [height].
  const ScrollableBox({
    super.key,
    this.height,
    this.width,
    required this.child,
  });

  /// The box height, in logical pixels. Null lets the child decide.
  final double? height;

  /// The box width, in logical pixels. Null lets the child decide.
  final double? width;

  /// The widget inside the box.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        height: height,
        width: width,
        child: child,
      ),
    );
  }
}
