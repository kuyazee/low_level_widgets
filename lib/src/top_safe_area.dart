import 'package:flutter/widgets.dart';

/// An empty widget as tall as the top safe-area inset.
///
/// Put it first in a screen without an app bar so the content starts below
/// the status bar or the notch.
class TopSafeArea extends StatelessWidget {
  /// Creates a spacer for the top inset, at least [minimum] tall.
  const TopSafeArea({
    super.key,
    this.minimum = 0,
  }) : assert(minimum >= 0);

  /// The smallest height, in logical pixels, used when the inset is smaller.
  final double minimum;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.only(top: minimum),
      bottom: false,
      child: const SizedBox.shrink(),
    );
  }
}
