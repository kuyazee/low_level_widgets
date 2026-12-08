import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('wraps child in SingleChildScrollView and SizedBox',
      (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: ScrollableBox(
          height: 200,
          width: 100,
          child: Placeholder(),
        ),
      ),
    );
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
    expect(sizedBox.height, 200);
    expect(sizedBox.width, 100);
  });
}
