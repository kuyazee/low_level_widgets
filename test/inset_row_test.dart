import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  const item = SizedBox(width: 20, height: 10);

  Future<void> show(WidgetTester tester, List<Widget> children) async {
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: InsetRow(
          padding: const EdgeInsets.all(5),
          gap: 8,
          children: children,
        ),
      ),
    ));
  }

  testWidgets('places gaps between children', (tester) async {
    await show(tester, [item, item]);
    final items = find.byWidget(item);
    expect(tester.getTopLeft(items.first), const Offset(5, 5));
    expect(tester.getTopLeft(items.last), const Offset(33, 5));
  });

  testWidgets('no gap for single child', (tester) async {
    await show(tester, [item]);
    expect(tester.getTopLeft(find.byWidget(item)), const Offset(5, 5));
    final size = tester.getSize(find.byType(InsetRow));
    expect(size.height, 20);
  });
}
