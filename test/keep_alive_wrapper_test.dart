import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

class _Counter extends StatefulWidget {
  const _Counter();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) =>
      SizedBox(height: 600, child: Text('$count'));
}

void main() {
  Future<void> show(WidgetTester tester, {required bool keepAlive}) {
    return tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: ListView(
        children: [
          KeepAliveWrapper(keepAlive: keepAlive, child: const _Counter()),
          const SizedBox(height: 3000),
        ],
      ),
    ));
  }

  Future<void> scrollAwayAndBack(WidgetTester tester) async {
    await tester.drag(find.byType(ListView), const Offset(0, -2500));
    await tester.pump();
    await tester.drag(find.byType(ListView), const Offset(0, 2500));
    await tester.pump();
  }

  testWidgets('keeps state after scrolling out of view', (tester) async {
    await show(tester, keepAlive: true);
    tester.state<_CounterState>(find.byType(_Counter)).count = 7;
    await scrollAwayAndBack(tester);
    expect(tester.state<_CounterState>(find.byType(_Counter)).count, 7);
  });

  testWidgets('drops state when keepAlive is false', (tester) async {
    await show(tester, keepAlive: false);
    tester.state<_CounterState>(find.byType(_Counter)).count = 7;
    await scrollAwayAndBack(tester);
    expect(tester.state<_CounterState>(find.byType(_Counter)).count, 0);
  });
}
