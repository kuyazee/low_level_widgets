import 'package:flutter/widgets.dart';

/// Fades a child in or out while keeping its state alive.
///
/// When [isVisible] is false the child is hidden from the accessibility tree
/// and faded to zero opacity, but its subtree stays mounted so animations
/// and controllers survive.
class AnimatedVisibility extends StatelessWidget {
  const AnimatedVisibility({
    super.key,
    required this.isVisible,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    this.curve = Curves.fastOutSlowIn,
  });

  final bool isVisible;
  final Widget child;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisible,
      maintainAnimation: true,
      maintainState: true,
      child: AnimatedOpacity(
        duration: duration,
        curve: curve,
        opacity: isVisible ? 1 : 0,
        child: child,
      ),
    );
  }
}
