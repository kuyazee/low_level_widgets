import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  Widget host(VoidCallback? onTap) => Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: PressScale(
            onTap: onTap,
            scale: 0.9,
            child: const SizedBox(key: Key('card'), width: 100, height: 100),
          ),
        ),
      );

  double scaleOf(WidgetTester tester) =>
      tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;

  testWidgets('shrinks while pressed and calls onTap on release',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(host(() => taps++));
    final gesture = await tester
        .startGesture(tester.getCenter(find.byKey(const Key('card'))));
    await tester.pump();
    expect(scaleOf(tester), 0.9);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(scaleOf(tester), 1);
    expect(taps, 1);
  });

  testWidgets('does not react when onTap is null', (tester) async {
    await tester.pumpWidget(host(null));
    final gesture = await tester
        .startGesture(tester.getCenter(find.byKey(const Key('card'))));
    await tester.pump();
    expect(scaleOf(tester), 1);
    await gesture.up();
  });
}
