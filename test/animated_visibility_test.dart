import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('visible child has opacity 1', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AnimatedVisibility(
          isVisible: true,
          child: Text('hello'),
        ),
      ),
    );
    final opacity =
        tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity));
    expect(opacity.opacity, 1.0);
  });

  testWidgets('hidden child has opacity 0 and stays mounted', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AnimatedVisibility(
          isVisible: false,
          child: Text('hello'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('hello', skipOffstage: false), findsOneWidget);
    final opacity = tester.widget<AnimatedOpacity>(
        find.byType(AnimatedOpacity, skipOffstage: false));
    expect(opacity.opacity, 0.0);
  });
}
