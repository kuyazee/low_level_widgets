import 'package:flutter/widgets.dart';

/// Fades a child and blocks taps on it while [isDisabled] is true.
///
/// Use it for a group of controls, such as a form section, that should look
/// and act inactive together.
class Disabled extends StatelessWidget {
  /// Creates a widget that disables [child] when [isDisabled] is true.
  const Disabled({
    super.key,
    required this.isDisabled,
    this.opacity = 0.4,
    required this.child,
  }) : assert(opacity >= 0 && opacity <= 1);

  /// Whether the child ignores pointer input and shows faded.
  final bool isDisabled;

  /// The child's opacity while disabled, from 0 to 1.
  final double opacity;

  /// The widget to disable.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: isDisabled,
      child: Opacity(
        opacity: isDisabled ? opacity : 1,
        child: child,
      ),
    );
  }
}
