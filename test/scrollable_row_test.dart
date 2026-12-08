import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('scrolls horizontally with gaps and padding', (tester) async {
    const item = SizedBox(width: 300, height: 40);
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: ScrollableRow(
        padding: EdgeInsets.symmetric(horizontal: 16),
        gap: 10,
        children: [item, item, item, item],
      ),
    ));
    final scrollView = tester
        .widget<SingleChildScrollView>(find.byType(SingleChildScrollView));
    expect(scrollView.scrollDirection, Axis.horizontal);
    final items = find.byWidget(item);
    expect(tester.getTopLeft(items.at(0)).dx, 16);
    expect(tester.getTopLeft(items.at(1)).dx, 16 + 300 + 10);

    await tester.drag(find.byType(ScrollableRow), const Offset(-200, 0));
    await tester.pump();
    expect(tester.getTopLeft(items.at(0)).dx, 16 - 200);
  });
}
