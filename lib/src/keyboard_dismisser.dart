import 'package:flutter/widgets.dart';

/// Closes the on-screen keyboard when the user taps outside a text field.
///
/// Wrap a screen body with it. Taps that a child handles, such as a button
/// press, do not reach it.
class KeyboardDismisser extends StatelessWidget {
  /// Creates a widget that removes focus when the area around [child] is
  /// tapped.
  const KeyboardDismisser({
    super.key,
    this.onDismiss,
    required this.child,
  });

  /// Called right before focus is removed. Not called when nothing has focus.
  final VoidCallback? onDismiss;

  /// The area that listens for taps.
  final Widget child;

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
