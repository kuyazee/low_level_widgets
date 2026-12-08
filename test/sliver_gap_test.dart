import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  const a =
      SliverToBoxAdapter(child: SizedBox(key: Key('a'), width: 30, height: 30));
  const b =
      SliverToBoxAdapter(child: SizedBox(key: Key('b'), width: 30, height: 30));

  testWidgets('adds vertical space in a vertical scroll view', (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: CustomScrollView(slivers: [a, SliverGap(24), b]),
    ));
    expect(tester.getTopLeft(find.byKey(const Key('b'))).dy, 54);
  });

  testWidgets('adds horizontal space in a horizontal scroll view',
      (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: CustomScrollView(
        scrollDirection: Axis.horizontal,
        slivers: [a, SliverGap(24), b],
      ),
    ));
    expect(tester.getTopLeft(find.byKey(const Key('b'))).dx, 54);
  });
}
