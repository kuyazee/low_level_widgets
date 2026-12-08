import 'package:flutter/widgets.dart';

/// Returns [children] with a gap, and an optional separator, between each pair.
///
/// With a [separator], each pair gets `gap`, the separator, then `gap` again.
/// Each copy of the separator gets its own key, so a keyed separator does not
/// cause duplicate-key errors.
List<Widget> spacedChildren({
  required List<Widget> children,
  required Axis axis,
  double gap = 0,
  Widget? separator,
}) {
  if (children.length < 2 || (gap <= 0 && separator == null)) {
    return children;
  }
  final space = gap > 0
      ? (axis == Axis.vertical ? SizedBox(height: gap) : SizedBox(width: gap))
      : null;
  return [
    for (var i = 0; i < children.length; i++) ...[
      if (i > 0) ...[
        if (space != null) space,
        if (separator != null) ...[
          KeyedSubtree(key: _SeparatorKey(i), child: separator),
          if (space != null) space,
        ],
      ],
      children[i],
    ],
  ];
}

class _SeparatorKey extends ValueKey<int> {
  const _SeparatorKey(super.value);
}
