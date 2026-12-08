import 'package:flutter/widgets.dart';

/// Keeps a child's state when it scrolls out of a lazy list or page view.
///
/// Wrap a tab body or a list item that holds a form, video or scroll
/// position you do not want to lose.
class KeepAliveWrapper extends StatefulWidget {
  /// Creates a wrapper that keeps [child] alive while [keepAlive] is true.
  const KeepAliveWrapper({
    super.key,
    this.keepAlive = true,
    required this.child,
  });

  /// Whether to keep the child's state when it leaves the visible area.
  final bool keepAlive;

  /// The widget to keep alive.
  final Widget child;

  @override
  State<KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}

class _KeepAliveWrapperState extends State<KeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => widget.keepAlive;

  @override
  void didUpdateWidget(KeepAliveWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keepAlive != widget.keepAlive) updateKeepAlive();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
