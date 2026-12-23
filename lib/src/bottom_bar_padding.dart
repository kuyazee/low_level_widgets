import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Insets a floating bar at the bottom of the screen.
///
/// Place this inside a bottom-aligned [Stack] or [Align]. Leave the scroll
/// view outside it so content can move behind the bar.
///
/// On iOS the bar sits closer to the home indicator. Elsewhere it stays
/// above the full system navigation inset. Use [SafeArea] when the entire
/// bottom inset must stay clear on every platform.
class BottomBarPadding extends StatelessWidget {
  /// Pads [child] on the left, right and bottom.
  const BottomBarPadding({
    super.key,
    this.minimum = 4,
    this.platform,
    required this.child,
  }) : assert(minimum >= 0 && minimum < double.infinity);

  /// Minimum distance from the bottom edge, in logical pixels.
  final double minimum;

  /// Overrides [defaultTargetPlatform] for platform previews.
  final TargetPlatform? platform;

  /// The floating bar.
  final Widget child;

  /// The padding applied to the bar, useful for sizing a scroll view's
  /// trailing space so the last item can scroll clear of the bar.
  static EdgeInsets insetsOf(
    BuildContext context, {
    double minimum = 4,
    TargetPlatform? platform,
  }) {
    assert(minimum >= 0 && minimum < double.infinity);
    final padding = MediaQuery.paddingOf(context);
    var bottom = padding.bottom;
    if ((platform ?? defaultTargetPlatform) == TargetPlatform.iOS) {
      // Use up to 14 points of the inset and keep at least 14 when available.
      bottom = math.min(bottom, math.max(14.0, bottom - 14));
    }
    return EdgeInsets.fromLTRB(
      padding.left,
      0,
      padding.right,
      math.max(minimum, bottom),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: insetsOf(context, minimum: minimum, platform: platform),
      child: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        removeLeft: true,
        removeRight: true,
        child: child,
      ),
    );
  }
}
