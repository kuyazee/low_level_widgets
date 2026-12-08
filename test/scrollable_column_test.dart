import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  Widget host(Widget child) => Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(data: const MediaQueryData(), child: child),
      );

  testWidgets('renders a scrollable column with gaps', (tester) async {
    const item = SizedBox(width: 10, height: 50);
    await tester.pumpWidget(host(const ScrollableColumn(
      gap: 6,
      children: [item, item],
    )));
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    final items = find.byWidget(item);
    expect(tester.getTopLeft(items.last).dy, 56);
  });

  testWidgets('expanded wraps in Expanded', (tester) async {
    await tester.pumpWidget(host(const Column(
      children: [
        ScrollableColumn.expanded(children: [SizedBox(height: 50)]),
      ],
    )));
    expect(find.byType(Expanded), findsOneWidget);
  });

  testWidgets('shows a scrollbar that uses the given controller',
      (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(host(ScrollableColumn(
      hasScrollBar: true,
      controller: controller,
      children: const [SizedBox(height: 50)],
    )));
    final scrollbar = tester.widget<RawScrollbar>(find.byType(RawScrollbar));
    expect(scrollbar.controller, controller);
  });

  testWidgets('fillViewport lets a Spacer push the last child to the bottom',
      (tester) async {
    const bottom = SizedBox(key: Key('bottom'), height: 40);
    await tester.pumpWidget(host(const ScrollableColumn(
      fillViewport: true,
      padding: EdgeInsets.all(10),
      children: [SizedBox(height: 40), Spacer(), bottom],
    )));
    final screenHeight =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;
    expect(tester.getBottomLeft(find.byKey(const Key('bottom'))).dy,
        screenHeight - 10);
  });

  testWidgets('fillViewport still scrolls when content is taller',
      (tester) async {
    await tester.pumpWidget(host(const ScrollableColumn(
      fillViewport: true,
      children: [SizedBox(height: 2000)],
    )));
    final position =
        tester.state<ScrollableState>(find.byType(Scrollable)).position;
    expect(position.maxScrollExtent, greaterThan(0));
  });
}
