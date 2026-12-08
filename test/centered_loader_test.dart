// package:material_ui needs Flutter 3.47 or later, and this package supports 3.24.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() {
  testWidgets('centers an indicator of the given size and color',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: CenteredLoader(size: 24, strokeWidth: 2, color: Color(0xff00aa00)),
    ));
    final finder = find.byType(CircularProgressIndicator);
    final indicator = tester.widget<CircularProgressIndicator>(finder);
    expect(indicator.strokeWidth, 2);
    expect(indicator.color, const Color(0xff00aa00));
    expect(tester.getSize(finder), const Size(24, 24));
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(tester.getCenter(finder), screen.center(Offset.zero));
  });
}
