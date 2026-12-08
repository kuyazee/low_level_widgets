import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('renders a scrollable column', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: ScrollableColumn(
          children: [
            SizedBox(height: 50),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(find.byType(Column), findsOneWidget);
  });

  testWidgets('expanded wraps in Expanded', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            ScrollableColumn.expanded(
              children: [SizedBox(height: 50)],
            ),
          ],
        ),
      ),
    );
    expect(find.byType(Expanded), findsOneWidget);
  });

  testWidgets('shows scrollbar when hasScrollBar is true', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: ScrollableColumn(
          hasScrollBar: true,
          controller: controller,
          children: const [SizedBox(height: 50)],
        ),
      ),
    );
    expect(find.byType(RawScrollbar), findsOneWidget);
  });
}
