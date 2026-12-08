import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  const item = SizedBox(width: 20, height: 10);
  const line = SizedBox(key: Key('line'), width: 20, height: 1);

  Widget host(Widget child) => Directionality(
        textDirection: TextDirection.ltr,
        child: Align(alignment: Alignment.topLeft, child: child),
      );

  testWidgets('InsetColumn puts the gap on both sides of a separator',
      (tester) async {
    await tester.pumpWidget(host(const InsetColumn(
      gap: 4,
      separator: line,
      children: [item, item, item],
    )));
    expect(find.byKey(const Key('line')), findsNWidgets(2));
    final items = find.byWidget(item);
    expect(tester.getTopLeft(items.at(1)).dy, 10 + 4 + 1 + 4);
    expect(tester.getSize(find.byType(InsetColumn)).height, 3 * 10 + 2 * 9);
  });

  testWidgets('InsetRow places a separator with no gap', (tester) async {
    await tester.pumpWidget(host(const InsetRow(
      mainAxisSize: MainAxisSize.min,
      separator: SizedBox(key: Key('bar'), width: 2, height: 10),
      children: [item, item],
    )));
    expect(find.byKey(const Key('bar')), findsOneWidget);
    expect(tester.getTopLeft(find.byWidget(item).last).dx, 22);
  });

  testWidgets('a single child gets no separator', (tester) async {
    await tester.pumpWidget(host(const InsetColumn(
      gap: 4,
      separator: line,
      children: [item],
    )));
    expect(find.byKey(const Key('line')), findsNothing);
  });
}
