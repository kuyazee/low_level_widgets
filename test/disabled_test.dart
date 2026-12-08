import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  Future<int> tapCount(WidgetTester tester, {required bool isDisabled}) async {
    var taps = 0;
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: Disabled(
        isDisabled: isDisabled,
        opacity: 0.3,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => taps++,
          child: const SizedBox(key: Key('target'), width: 50, height: 50),
        ),
      ),
    ));
    await tester.tap(find.byKey(const Key('target')), warnIfMissed: false);
    return taps;
  }

  testWidgets('blocks taps and fades while disabled', (tester) async {
    expect(await tapCount(tester, isDisabled: true), 0);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.3);
  });

  testWidgets('passes taps through and is opaque while enabled',
      (tester) async {
    expect(await tapCount(tester, isDisabled: false), 1);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 1);
  });
}
