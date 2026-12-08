import 'package:flutter/widgets.dart';

/// A [Column] inside a [SingleChildScrollView] with an optional scrollbar.
///
/// Use [ScrollableColumn.expanded] when the scrollable area should fill
/// remaining space inside a parent column or flex layout.
class ScrollableColumn extends StatelessWidget {
  const ScrollableColumn({
    super.key,
    this.hasScrollBar = false,
    this.isExpanded = false,
    this.padding,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    this.physics,
    this.controller,
    this.scrollbarThumbColor,
    this.scrollbarTrackColor,
    this.children = const <Widget>[],
  });

  const ScrollableColumn.expanded({
    super.key,
    this.padding,
    this.hasScrollBar = false,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
    this.physics,
    this.controller,
    this.scrollbarThumbColor,
    this.scrollbarTrackColor,
    this.children = const <Widget>[],
  }) : isExpanded = true;

  final bool isExpanded;
  final bool hasScrollBar;
  final EdgeInsets? padding;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;
  final MainAxisSize mainAxisSize;
  final TextDirection? textDirection;
  final VerticalDirection verticalDirection;
  final TextBaseline? textBaseline;
  final List<Widget> children;
  final ScrollPhysics? physics;
  final ScrollController? controller;

  /// Thumb color for the scrollbar when [hasScrollBar] is true.
  final Color? scrollbarThumbColor;

  /// Track color for the scrollbar when [hasScrollBar] is true.
  final Color? scrollbarTrackColor;

  @override
  Widget build(BuildContext context) {
    Widget body = SingleChildScrollView(
      physics: physics,
      controller: controller,
      padding: padding,
      child: Column(
        mainAxisAlignment: mainAxisAlignment,
        mainAxisSize: mainAxisSize,
        crossAxisAlignment: crossAxisAlignment,
        textDirection: textDirection,
        verticalDirection: verticalDirection,
        textBaseline: textBaseline,
        children: children,
      ),
    );

    if (hasScrollBar) {
      body = RawScrollbar(
        controller: controller,
        interactive: true,
        thumbVisibility: true,
        trackVisibility: true,
        thickness: 8,
        thumbColor: scrollbarThumbColor,
        trackColor: scrollbarTrackColor,
        child: body,
      );
    }

    if (isExpanded) {
      return Expanded(child: body);
    }
    return body;
  }
}
