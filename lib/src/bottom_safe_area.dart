import 'package:flutter/widgets.dart';

/// A zero-size widget that reserves the bottom safe-area inset.
///
/// Drop it at the end of a scrollable list so the last item clears the
/// home indicator or navigation bar.
class BottomSafeArea extends StatelessWidget {
  const BottomSafeArea({
    super.key,
    this.minimum = 20,
  });

  /// The smallest bottom padding to apply, in logical pixels.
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
