import 'package:flutter/widgets.dart';

/// A [SafeArea] with [padding] inside it.
///
/// The padding is added on top of the system insets, so content keeps the
/// same margin from the notch as from a plain screen edge.
class PaddedSafeArea extends StatelessWidget {
  /// Creates a safe area that also pads [child] by [padding].
  const PaddedSafeArea({
    super.key,
    this.left = true,
    this.top = true,
    this.right = true,
    this.bottom = true,
    this.minimum = EdgeInsets.zero,
    this.maintainBottomViewPadding = false,
    required this.padding,
    required this.child,
  });

  /// Whether to avoid system intrusions on the left.
  final bool left;

  /// Whether to avoid system intrusions at the top, such as the status bar.
  final bool top;

  /// Whether to avoid system intrusions on the right.
  final bool right;

  /// Whether to avoid system intrusions at the bottom, such as the home
  /// indicator.
  final bool bottom;

  /// The smallest insets to use when the system insets are smaller.
  final EdgeInsets minimum;

  /// Whether to keep the bottom inset while the keyboard is open.
  final bool maintainBottomViewPadding;

  /// Space inside the safe area, around [child].
  final EdgeInsetsGeometry padding;

  /// The widget to inset.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
      minimum: minimum,
      maintainBottomViewPadding: maintainBottomViewPadding,
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}
