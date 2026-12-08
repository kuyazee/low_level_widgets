import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('renders text with padding', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: PaddedText(
            'hello',
            padding: EdgeInsets.all(10),
          ),
        ),
      ),
    );
    expect(find.text('hello'), findsOneWidget);
    expect(tester.getTopLeft(find.text('hello')), const Offset(10, 10));
  });
}
