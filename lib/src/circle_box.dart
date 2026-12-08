import 'package:flutter/widgets.dart';

/// A filled circle of a fixed size with a centered child.
///
/// Use it for avatars with initials, badges and icon backgrounds. The child
/// is clipped to the circle.
class CircleBox extends StatelessWidget {
  /// Creates a circle [size] logical pixels across.
  const CircleBox({
    super.key,
    required this.size,
    this.color,
    this.border,
    this.child,
  }) : assert(size >= 0);

  /// The diameter of the circle, in logical pixels.
  final double size;

  /// The fill color. Null draws no fill.
  final Color? color;

  /// An optional outline, such as `Border.all(color: ..., width: 2)`.
  final BoxBorder? border;

  /// The widget centered inside the circle.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          border: border,
          shape: BoxShape.circle,
        ),
        child: child == null ? null : ClipOval(child: Center(child: child)),
      ),
    );
  }
}
