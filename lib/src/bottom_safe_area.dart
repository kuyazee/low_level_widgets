import 'package:flutter/widgets.dart';

/// An empty widget as tall as the bottom safe-area inset.
///
/// Put it last in a scrolling column so the final item clears the home
/// indicator or the system navigation bar.
class BottomSafeArea extends StatelessWidget {
  /// Creates a spacer for the bottom inset, at least [minimum] tall.
  const BottomSafeArea({
    super.key,
    this.minimum = 20,
  }) : assert(minimum >= 0);

  /// The smallest height, in logical pixels, used when the inset is smaller.
  final double minimum;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.only(bottom: minimum),
      top: false,
      child: const SizedBox.shrink(),
    );
  }
}
