import 'package:flutter/widgets.dart';

/// A wrapper that unfocuses the current text field when the user taps outside.
class KeyboardDismisser extends StatelessWidget {
  const KeyboardDismisser({
    super.key,
    required this.child,
    this.onDismiss,
  });

  final Widget child;

  /// Called just before the focus is removed.
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus && currentFocus.hasFocus) {
          onDismiss?.call();
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: child,
    );
  }
}
