import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('removes the overscroll indicator for descendants',
      (tester) async {
    late ScrollBehavior behavior;
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: NoOverscrollIndicator(
        child: Builder(builder: (context) {
          behavior = ScrollConfiguration.of(context);
          return const SizedBox();
        }),
      ),
    ));
    final indicator = behavior.buildOverscrollIndicator(
      tester.element(find.byType(SizedBox)),
      const SizedBox(key: Key('content')),
      const ScrollableDetails.vertical(),
    );
    expect(indicator, isA<SizedBox>());
    expect((indicator as SizedBox).key, const Key('content'));
  });
}
