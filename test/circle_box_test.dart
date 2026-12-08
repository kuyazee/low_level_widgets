import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('draws a circle of the given size around a centered child',
      (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: CircleBox(
          size: 40,
          color: Color(0xff3366ff),
          child: SizedBox(key: Key('dot'), width: 10, height: 10),
        ),
      ),
    ));
    expect(tester.getSize(find.byType(CircleBox)), const Size(40, 40));
    expect(
        tester.getCenter(find.byKey(const Key('dot'))), const Offset(20, 20));
    final box = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
    final decoration = box.decoration as BoxDecoration;
    expect(decoration.shape, BoxShape.circle);
    expect(decoration.color, const Color(0xff3366ff));
  });
}
