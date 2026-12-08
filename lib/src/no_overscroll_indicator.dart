import 'package:flutter/widgets.dart';

/// Removes the overscroll glow or stretch from scroll views below it.
///
/// Keeps the rest of the inherited [ScrollBehavior], such as scrollbars and
/// drag devices.
class NoOverscrollIndicator extends StatelessWidget {
  /// Creates a widget that turns off the overscroll indicator for [child].
  const NoOverscrollIndicator({
    super.key,
    required this.child,
  });

  /// The subtree whose scroll views lose the overscroll indicator.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
      child: child,
    );
  }
}
