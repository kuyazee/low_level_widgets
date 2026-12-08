import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('limits width and centers the child at the top', (tester) async {
    const child =
        SizedBox(key: Key('child'), width: double.infinity, height: 20);
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: MaxWidthBox(maxWidth: 400, child: child),
    ));
    final screenWidth =
        tester.view.physicalSize.width / tester.view.devicePixelRatio;
    final box = find.byKey(const Key('child'));
    expect(tester.getSize(box).width, 400);
    expect(tester.getTopLeft(box), Offset((screenWidth - 400) / 2, 0));
  });

  testWidgets('takes the full width when the space is narrower',
      (tester) async {
    const child =
        SizedBox(key: Key('child'), width: double.infinity, height: 20);
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: 300,
          child: MaxWidthBox(maxWidth: 400, child: child),
        ),
      ),
    ));
    expect(tester.getSize(find.byKey(const Key('child'))).width, 300);
  });
}
