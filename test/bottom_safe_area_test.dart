import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('renders a SafeArea with bottom minimum', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: BottomSafeArea(minimum: 30),
      ),
    );
    final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
    expect(safeArea.minimum, const EdgeInsets.only(bottom: 30));
    expect(safeArea.top, false);
  });

  testWidgets('defaults to 20', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: BottomSafeArea(),
      ),
    );
    final safeArea = tester.widget<SafeArea>(find.byType(SafeArea));
    expect(safeArea.minimum, const EdgeInsets.only(bottom: 20));
  });
}
