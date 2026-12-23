import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  const bar = SizedBox(height: 48, width: double.infinity);
  Future<Rect> pumpBar(
    WidgetTester tester, {
    required EdgeInsets padding,
    TargetPlatform? platform,
    double minimum = 4,
  }) async {
    await tester.pumpWidget(MediaQuery(
      data: MediaQueryData(padding: padding, viewPadding: padding),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: BottomBarPadding(
          platform: platform,
          minimum: minimum,
          child: bar,
        ),
      ),
    ));
    return tester.getRect(find.byWidget(bar));
  }

  testWidgets('keeps the bar near the iOS home indicator after rotation',
      (tester) async {
    const ios = TargetPlatform.iOS;
    final portrait = await pumpBar(tester,
        platform: ios, padding: const EdgeInsets.only(bottom: 34));
    expect(portrait.bottom, 580);
    final landscape = await pumpBar(tester,
        platform: ios, padding: const EdgeInsets.fromLTRB(42, 10, 36, 21));
    expect(landscape, const Rect.fromLTRB(42, 538, 764, 586));
    final inner = MediaQuery.of(tester.element(find.byWidget(bar)));
    expect(inner.padding, const EdgeInsets.only(top: 10));
  });

  testWidgets('keeps the whole Android navigation area clear', (tester) async {
    for (final bottom in [24.0, 48.0]) {
      final area = await pumpBar(tester,
          platform: TargetPlatform.android,
          padding: EdgeInsets.only(bottom: bottom));
      expect(area.bottom, 600 - bottom);
    }
  });

  testWidgets('uses the minimum when the bottom inset is smaller',
      (tester) async {
    final area = await pumpBar(tester, padding: EdgeInsets.zero);
    expect(area.bottom, 596);
    final custom = await pumpBar(tester,
        padding: const EdgeInsets.only(bottom: 12),
        platform: TargetPlatform.iOS,
        minimum: 18);
    expect(custom.bottom, 582);
  });

  testWidgets('exposes the same padding for scroll content', (tester) async {
    final area =
        await pumpBar(tester, padding: const EdgeInsets.only(bottom: 34));
    final outer = tester.element(find.byType(BottomBarPadding));
    final gap = BottomBarPadding.insetsOf(outer).bottom;
    expect(gap, 600 - area.bottom);
    expect(gap, defaultTargetPlatform == TargetPlatform.iOS ? 20 : 34);
  }, variant: TargetPlatformVariant.mobile());
}
