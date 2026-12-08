import 'package:flutter/widgets.dart';

/// Covers a child with a tinted barrier that blocks input while
/// [isBlocking] is true.
///
/// Use it to stop taps during a save or a network request. Pass the loading
/// indicator of your design system as [indicator].
class BlockingOverlay extends StatelessWidget {
  /// Creates an overlay that blocks [child] when [isBlocking] is true.
  const BlockingOverlay({
    super.key,
    required this.isBlocking,
    this.indicator,
    this.barrierColor = const Color(0x4D000000),
    required this.child,
  });

  /// Whether the barrier is shown and input to [child] is blocked.
  final bool isBlocking;

  /// A widget centered on the barrier, such as a progress indicator.
  final Widget? indicator;

  /// The tint drawn over [child]. Defaults to black at 30% opacity.
  final Color barrierColor;

  /// The widget under the barrier.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isBlocking)
          Positioned.fill(
            child: AbsorbPointer(
              child: ColoredBox(
                color: barrierColor,
                child: indicator == null ? null : Center(child: indicator),
              ),
            ),
          ),
      ],
    );
  }
}
