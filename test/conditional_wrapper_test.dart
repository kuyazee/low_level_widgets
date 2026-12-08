import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  Widget wrap(BuildContext context, Widget child) => Padding(
      key: const Key('wrapper'), padding: EdgeInsets.zero, child: child);
  Widget other(BuildContext context, Widget child) => Padding(
      key: const Key('fallback'), padding: EdgeInsets.zero, child: child);
  const child = SizedBox(key: Key('child'));

  testWidgets('wraps when the condition is true', (tester) async {
    await tester.pumpWidget(
        ConditionalWrapper(condition: true, wrapper: wrap, child: child));
    expect(find.byKey(const Key('wrapper')), findsOneWidget);
    expect(find.byKey(const Key('child')), findsOneWidget);
  });

  testWidgets('returns the bare child when false and no fallback',
      (tester) async {
    await tester.pumpWidget(
        ConditionalWrapper(condition: false, wrapper: wrap, child: child));
    expect(find.byKey(const Key('wrapper')), findsNothing);
    expect(find.byKey(const Key('child')), findsOneWidget);
  });

  testWidgets('uses the fallback when false', (tester) async {
    await tester.pumpWidget(ConditionalWrapper(
        condition: false, wrapper: wrap, fallback: other, child: child));
    expect(find.byKey(const Key('fallback')), findsOneWidget);
  });
}
