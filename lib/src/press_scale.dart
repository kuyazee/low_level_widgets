import 'package:flutter/widgets.dart';

/// Shrinks a child slightly while it is pressed, then calls [onTap].
///
/// Gives cards and custom buttons touch feedback without an ink ripple.
/// When [onTap] is null the child does not react to touch.
class PressScale extends StatefulWidget {
  /// Creates a tappable child that scales to [scale] while pressed.
  const PressScale({
    super.key,
    required this.onTap,
    this.scale = 0.96,
    this.duration = const Duration(milliseconds: 100),
    this.curve = Curves.easeOut,
    required this.child,
  }) : assert(scale > 0);

  /// Called when the press ends inside the child. Null turns the effect off.
  final VoidCallback? onTap;

  /// The child's scale while pressed. 1 means no change.
  final double scale;

  /// How long the shrink and the release take.
  final Duration duration;

  /// The easing of the shrink and the release.
  final Curve curve;

  /// The widget that reacts to presses.
  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed != value) setState(() => _isPressed = value);
  }

  @override
  void didUpdateWidget(PressScale oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.onTap == null) _isPressed = false;
  }

  @override
  Widget build(BuildContext context) {
    final onTap = widget.onTap;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: onTap == null ? null : (_) => _setPressed(true),
      onTapUp: onTap == null ? null : (_) => _setPressed(false),
      onTapCancel: onTap == null ? null : () => _setPressed(false),
      onTap: onTap,
      child: AnimatedScale(
        scale: _isPressed ? widget.scale : 1,
        duration: widget.duration,
        curve: widget.curve,
        child: widget.child,
      ),
    );
  }
}
