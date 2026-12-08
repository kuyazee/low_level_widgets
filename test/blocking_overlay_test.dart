import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  Future<int> tapCount(WidgetTester tester, {required bool isBlocking}) async {
    var taps = 0;
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: BlockingOverlay(
        isBlocking: isBlocking,
        indicator: const SizedBox(key: Key('spinner'), width: 20, height: 20),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => taps++,
          child: const SizedBox.expand(key: Key('target')),
        ),
      ),
    ));
    await tester.tap(find.byKey(const Key('target')), warnIfMissed: false);
    return taps;
  }

  testWidgets('blocks taps and shows the indicator while blocking',
      (tester) async {
    expect(await tapCount(tester, isBlocking: true), 0);
    expect(find.byKey(const Key('spinner')), findsOneWidget);
  });

  testWidgets('passes taps and hides the indicator when not blocking',
      (tester) async {
    expect(await tapCount(tester, isBlocking: false), 1);
    expect(find.byKey(const Key('spinner')), findsNothing);
  });
}
