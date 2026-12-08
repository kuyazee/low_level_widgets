import 'package:flutter/widgets.dart';

/// A [SingleChildScrollView] wrapping a [SizedBox].
///
/// Use when a fixed-size child might overflow and needs to scroll.
class ScrollableBox extends StatelessWidget {
  const ScrollableBox({
    super.key,
    this.height,
    this.width,
    required this.child,
  });

  final double? height;
  final double? width;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        height: height,
        width: width,
        child: child,
      ),
    );
  }
}
