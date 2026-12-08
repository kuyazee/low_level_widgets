import 'package:flutter/widgets.dart';

/// Fades a child in or out while keeping its state.
///
/// While [isVisible] is false the child is faded out, takes no space, and
/// is skipped by hit testing and accessibility. Its subtree stays mounted,
/// so controllers and animations inside it keep running.
class AnimatedVisibility extends StatelessWidget {
  /// Creates a widget that fades [child] when [isVisible] changes.
  const AnimatedVisibility({
    super.key,
    required this.isVisible,
    this.duration = const Duration(milliseconds: 500),
    this.curve = Curves.fastOutSlowIn,
    required this.child,
  });

  /// Whether the child is shown.
  final bool isVisible;

  /// How long the fade takes.
  final Duration duration;

  /// The easing of the fade.
  final Curve curve;

  /// The widget to show or hide.
  final Widget child;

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
