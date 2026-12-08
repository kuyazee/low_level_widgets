import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('wraps child in SafeArea then Padding', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: PaddedSafeArea(
            padding: EdgeInsets.all(16),
            child: SizedBox(width: 50, height: 50),
          ),
        ),
      ),
    );
    expect(find.byType(SafeArea), findsOneWidget);
    expect(find.byType(Padding), findsWidgets);
  });

  testWidgets('passes SafeArea flags through', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: PaddedSafeArea(
            top: false,
            bottom: false,
            padding: EdgeInsets.zero,
            child: SizedBox(),
          ),
        ),
      ),
    );
    final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
    expect(safeArea.top, false);
    expect(safeArea.bottom, false);
  });
}
