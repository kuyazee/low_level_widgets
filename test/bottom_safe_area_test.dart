import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  Future<Size> sizeOf(WidgetTester tester, Widget spacer,
      {EdgeInsets inset = EdgeInsets.zero}) async {
    await tester.pumpWidget(MediaQuery(
      data: MediaQueryData(padding: inset),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Align(alignment: Alignment.topLeft, child: spacer),
      ),
    ));
    return tester.getSize(find.byWidget(spacer));
  }

  testWidgets('BottomSafeArea is as tall as the bottom inset', (tester) async {
    final size = await sizeOf(tester, const BottomSafeArea(),
        inset: const EdgeInsets.only(top: 50, bottom: 34));
    expect(size.height, 34);
  });

  testWidgets('BottomSafeArea uses the minimum when the inset is smaller',
      (tester) async {
    final size = await sizeOf(tester, const BottomSafeArea(minimum: 30));
    expect(size.height, 30);
  });

  testWidgets('TopSafeArea is as tall as the top inset', (tester) async {
    final size = await sizeOf(tester, const TopSafeArea(),
        inset: const EdgeInsets.only(top: 47, bottom: 34));
    expect(size.height, 47);
  });

  testWidgets('TopSafeArea uses the minimum when the inset is smaller',
      (tester) async {
    final size = await sizeOf(tester, const TopSafeArea(minimum: 12));
    expect(size.height, 12);
  });
}
