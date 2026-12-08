import 'package:flutter/widgets.dart';

/// Builds a wrapper around a child.
typedef ChildWrapperBuilder = Widget Function(
    BuildContext context, Widget child);

/// Wraps [child] with [wrapper] only when [condition] is true.
///
/// Saves writing the child twice in a ternary:
///
/// ```dart
/// ConditionalWrapper(
///   condition: isTappable,
///   wrapper: (context, child) => GestureDetector(onTap: onTap, child: child),
///   child: const Text('Open'),
/// )
/// ```
class ConditionalWrapper extends StatelessWidget {
  /// Creates a widget that wraps [child] when [condition] is true.
  const ConditionalWrapper({
    super.key,
    required this.condition,
    required this.wrapper,
    this.fallback,
    required this.child,
  });

  /// Whether to apply [wrapper].
  final bool condition;

  /// Builds the parent of [child] when [condition] is true.
  final ChildWrapperBuilder wrapper;

  /// Builds the parent of [child] when [condition] is false.
  ///
  /// When null, [child] is returned unwrapped.
  final ChildWrapperBuilder? fallback;

  /// The widget to wrap.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (condition) return wrapper(context, child);
    return fallback?.call(context, child) ?? child;
  }
}
