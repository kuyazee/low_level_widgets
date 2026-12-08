import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('wraps child in a GestureDetector', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: KeyboardDismisser(
          child: SizedBox(width: 100, height: 100),
        ),
      ),
    );
    expect(find.byType(GestureDetector), findsOneWidget);
    expect(find.byType(SizedBox), findsOneWidget);
  });
}
