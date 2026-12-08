// Renders the README images from the real widgets.
// Run from the package root: flutter test tool/readme_images_test.dart
import 'dart:io';
import 'dart:ui' as ui;

// package:material_ui needs Flutter 3.47 or later, and this package supports 3.24.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

const _blue = Color(0xFF3B6EF5);
const _blueLight = Color(0xFFDCE6FE);
const _space = Color(0xFFFDE7A7);
const _stage = Color(0xFFF1F3F6);
const _ink = Color(0xFF111827);
const _muted = Color(0xFF6B7280);
const _line = Color(0xFFE4E7EC);

const _tileWidth = 304.0;
const _tileHeight = 230.0;
const _gutter = 16.0;
const _sheetPadding = 24.0;
const _sheetWidth = _sheetPadding * 2 + _tileWidth * 3 + _gutter * 2;

void main() {
  setUpAll(_loadFonts);

  testWidgets('layout', (tester) async {
    await _capture(tester, 'layout', 'Layout', [
      _Tile(
        name: 'InsetColumn',
        caption: 'padding: 12, gap: 8',
        child: Center(
          child: ColoredBox(
            color: _space,
            child: InsetColumn(
              padding: const EdgeInsets.all(12),
              gap: 8,
              children: [_bar(140), _bar(100), _bar(120)],
            ),
          ),
        ),
      ),
      _Tile(
        name: 'InsetRow',
        caption: 'padding: 12, gap: 8',
        child: Center(
          child: ColoredBox(
            color: _space,
            child: InsetRow(
              mainAxisSize: MainAxisSize.min,
              padding: const EdgeInsets.all(12),
              gap: 8,
              children: [_square(), _square(), _square()],
            ),
          ),
        ),
      ),
      const _Tile(
        name: 'InsetColumn + separator',
        caption: 'gap: 8, separator: Divider()',
        child: Center(
          child: SizedBox(
            width: 180,
            child: ColoredBox(
              color: Colors.white,
              child: InsetColumn(
                padding: EdgeInsets.all(12),
                gap: 8,
                separator: Divider(height: 1),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Label('Account'),
                  _Label('Notifications'),
                  _Label('Privacy'),
                ],
              ),
            ),
          ),
        ),
      ),
      _Tile(
        name: 'MaxWidthBox',
        caption: 'maxWidth: 140',
        child: ColoredBox(
          color: _space,
          child: MaxWidthBox(
            maxWidth: 140,
            alignment: Alignment.center,
            child: Container(
              height: 90,
              decoration: _rounded(_blue),
            ),
          ),
        ),
      ),
      _Tile(
        name: 'CircleBox',
        caption: 'size: 44',
        child: Center(
          child: InsetRow(
            mainAxisSize: MainAxisSize.min,
            gap: 12,
            children: [
              const CircleBox(size: 44, color: _space, child: _Label('AB')),
              const CircleBox(
                size: 44,
                color: _blue,
                child: _Label('Z', color: Colors.white),
              ),
              CircleBox(
                size: 44,
                border: Border.all(color: _blue, width: 2),
                child: const Icon(Icons.add, color: _blue, size: 20),
              ),
            ],
          ),
        ),
      ),
      _Tile(
        name: 'ConditionalWrapper',
        caption: 'wraps the child only when true',
        child: _Pair(
          leftLabel: 'condition: false',
          left: _chipIf(false),
          rightLabel: 'condition: true',
          right: _chipIf(true),
        ),
      ),
    ]);
  });

  testWidgets('scrolling', (tester) async {
    await _capture(tester, 'scrolling', 'Scrolling', [
      _Tile(
        name: 'ScrollableColumn',
        caption: 'gap: 8, hasScrollBar: true',
        child: ScrollableColumn(
          controller: ScrollController(),
          hasScrollBar: true,
          scrollbarThumbColor: _blue,
          scrollbarTrackColor: _blueLight,
          padding: const EdgeInsets.fromLTRB(12, 12, 20, 12),
          gap: 8,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [for (var i = 0; i < 8; i++) _bar(null)],
        ),
      ),
      _Tile(
        name: 'ScrollableColumn(fillViewport)',
        caption: 'Spacer pushes the button down',
        child: ScrollableColumn(
          fillViewport: true,
          padding: const EdgeInsets.all(12),
          gap: 6,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _Label('Welcome', bold: true),
            _bar(null, color: _blueLight, height: 10),
            const Spacer(),
            Container(
              height: 32,
              decoration: _rounded(_blue),
              alignment: Alignment.center,
              child: const _Label('Get started', color: Colors.white),
            ),
          ],
        ),
      ),
      _Tile(
        name: 'ScrollableRow',
        caption: 'gap: 8, keeps scrolling past the edge',
        child: Center(
          child: ScrollableRow(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            gap: 8,
            children: [
              for (final label in ['All', 'Fruit', 'Dairy', 'Bakery', 'Drinks'])
                Container(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: _rounded(_blueLight, radius: 16),
                  child: _Label(label),
                ),
            ],
          ),
        ),
      ),
      _Tile(
        name: 'ScrollableBox',
        caption: 'height: 260, scrolls in a smaller space',
        child: ScrollableBox(
          height: 260,
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [_blue, _blueLight],
              ),
            ),
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: 12),
            child: const _Label('height: 260', color: Colors.white),
          ),
        ),
      ),
      _Tile(
        name: 'SliverGap',
        caption: 'SliverGap(16) between slivers',
        child: ColoredBox(
          color: _space,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _sliverRow()),
              const SliverGap(16),
              SliverToBoxAdapter(child: _sliverRow()),
              const SliverGap(16),
              SliverToBoxAdapter(child: _sliverRow()),
              const SliverGap(16),
              SliverToBoxAdapter(child: _sliverRow()),
            ],
          ),
        ),
      ),
      _Tile(
        name: 'KeepAliveWrapper',
        caption: 'keeps state in lazy lists',
        child: _Pair(
          leftLabel: 'scroll away',
          left: _miniList(top: const _Label('Draft: Hi', size: 11)),
          arrow: true,
          rightLabel: 'scroll back',
          right: _miniList(top: const _Label('Draft: Hi', size: 11)),
        ),
      ),
      _Tile(
        name: 'NoOverscrollIndicator',
        caption: 'removes the glow or stretch',
        child: _Pair(
          leftLabel: 'default',
          left: _miniList(glow: true),
          rightLabel: 'wrapped',
          right: _miniList(),
        ),
      ),
    ]);
  });

  testWidgets('safe_areas', (tester) async {
    await _capture(tester, 'safe_areas', 'Safe areas and text', [
      _Tile(
        name: 'PaddedSafeArea',
        caption: 'padding: 10 inside the insets',
        child: Center(
          child: _Phone(
            child: Stack(
              children: [
                const SafeArea(child: ColoredBox(color: _space)),
                PaddedSafeArea(
                  padding: const EdgeInsets.all(10),
                  child: Container(decoration: _rounded(_blue, radius: 4)),
                ),
              ],
            ),
          ),
        ),
      ),
      _Tile(
        name: 'TopSafeArea',
        caption: 'a spacer as tall as the top inset',
        child: Center(
          child: _Phone(
            child: InsetColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.max,
              children: [
                const ColoredBox(color: _space, child: TopSafeArea()),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: InsetColumn(
                    gap: 6,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [_bar(null), _bar(null), _bar(null)],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      _Tile(
        name: 'BottomSafeArea',
        caption: 'a spacer as tall as the bottom inset',
        child: Center(
          child: _Phone(
            child: InsetColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: InsetColumn(
                    gap: 6,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [_bar(null), _bar(null), _bar(null)],
                  ),
                ),
                const ColoredBox(
                  color: _space,
                  child: BottomSafeArea(minimum: 0),
                ),
              ],
            ),
          ),
        ),
      ),
      const _Tile(
        name: 'PaddedText',
        caption: 'padding: 12',
        child: Center(
          child: ColoredBox(
            color: _space,
            child: ColoredBox(
              color: _space,
              child: PaddedText(
                'Hello there',
                padding: EdgeInsets.all(12),
                style: TextStyle(fontSize: 18, color: _ink),
              ),
            ),
          ),
        ),
      ),
    ]);
  });

  testWidgets('interaction', (tester) async {
    await _capture(
      tester,
      'interaction',
      'Interaction and state',
      [
        _Tile(
          name: 'KeyboardDismisser',
          caption: 'tap outside a field to close the keyboard',
          child: _Pair(
            leftLabel: 'typing',
            left: _keyboardPhone(open: true),
            arrow: true,
            rightLabel: 'tapped outside',
            right: _keyboardPhone(open: false),
          ),
        ),
        _Tile(
          name: 'Disabled',
          caption: 'fades the child and blocks taps',
          child: _Pair(
            leftLabel: 'isDisabled: false',
            left: _button('Pay'),
            rightLabel: 'isDisabled: true',
            right: Disabled(isDisabled: true, child: _button('Pay')),
          ),
        ),
        _Tile(
          name: 'PressScale',
          caption: 'shrinks while pressed',
          child: _Pair(
            leftLabel: 'idle',
            left: _card(),
            rightLabel: 'pressed',
            right: Transform.scale(scale: 0.9, child: _card()),
          ),
        ),
        _Tile(
          name: 'AnimatedVisibility',
          caption: 'fades out and keeps state',
          child: Center(
            child: InsetRow(
              mainAxisSize: MainAxisSize.min,
              gap: 14,
              children: [
                for (final (label, opacity) in [
                  ('visible', 1.0),
                  ('fading', 0.45),
                  ('hidden', 0.08),
                ])
                  InsetColumn(
                    gap: 6,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Opacity(opacity: opacity, child: _square(size: 52)),
                      _Label(label, size: 11, color: _muted),
                    ],
                  ),
              ],
            ),
          ),
        ),
        _Tile(
          name: 'BlockingOverlay',
          caption: 'blocks taps while saving',
          child: BlockingOverlay(
            isBlocking: true,
            indicator: const CenteredLoader(size: 28, strokeWidth: 3),
            child: InsetColumn(
              padding: const EdgeInsets.all(14),
              gap: 10,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _bar(null, color: Colors.white, height: 26),
                _bar(null, color: Colors.white, height: 26),
                _bar(null, height: 30),
              ],
            ),
          ),
        ),
        const _Tile(
          name: 'CenteredLoader',
          caption: 'size: 32',
          child: CenteredLoader(size: 32, color: _blue),
        ),
      ],
      legend: false,
    );
  });
}

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) throw StateError('Run this with flutter test.');
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String file) async =>
      ByteData.sublistView(File('$dir/$file').readAsBytesSync());
  await (FontLoader('Roboto')
        ..addFont(read('Roboto-Regular.ttf'))
        ..addFont(read('Roboto-Medium.ttf'))
        ..addFont(read('Roboto-Bold.ttf')))
      .load();
  await (FontLoader('MaterialIcons')
        ..addFont(read('MaterialIcons-Regular.otf')))
      .load();
}

Future<void> _capture(
  WidgetTester tester,
  String file,
  String title,
  List<Widget> tiles, {
  bool legend = true,
}) async {
  final rows = (tiles.length / 3).ceil();
  final height =
      _sheetPadding * 2 + 44 + rows * _tileHeight + (rows - 1) * _gutter;
  const ratio = 2.0;
  tester.view.devicePixelRatio = ratio;
  tester.view.physicalSize = Size(_sheetWidth, height) * ratio;
  addTearDown(tester.view.reset);

  final key = GlobalKey();
  await tester.pumpWidget(RepaintBoundary(
    key: key,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto', colorSchemeSeed: _blue),
      home: Material(
        color: const Color(0xFFF7F8FA),
        child: Padding(
          padding: const EdgeInsets.all(_sheetPadding),
          child: InsetColumn(
            gap: 16,
            children: [
              SizedBox(
                height: 28,
                child: InsetRow(
                  gap: 10,
                  children: [
                    _Label(title, size: 20, bold: true),
                    const Spacer(),
                    if (legend) ...[
                      Container(width: 14, height: 14, color: _space),
                      const _Label('space the widget adds',
                          size: 12, color: _muted),
                    ],
                  ],
                ),
              ),
              Wrap(spacing: _gutter, runSpacing: _gutter, children: tiles),
            ],
          ),
        ),
      ),
    ),
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 700));

  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: ratio);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('screenshots/$file.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

class _Tile extends StatelessWidget {
  const _Tile({required this.name, required this.caption, required this.child});

  final String name;
  final String caption;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _tileWidth,
      height: _tileHeight,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _line),
      ),
      child: InsetColumn(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Label(name, size: 15, bold: true),
          const SizedBox(height: 2),
          _Label(caption, size: 12, color: _muted),
          const SizedBox(height: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: ColoredBox(color: _stage, child: child),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(
    this.text, {
    this.size = 13,
    this.bold = false,
    this.color = _ink,
  });

  final String text;
  final double size;
  final bool bold;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: 'Roboto',
        fontSize: size,
        fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
        color: color,
      ),
    );
  }
}

class _Pair extends StatelessWidget {
  const _Pair({
    required this.leftLabel,
    required this.left,
    required this.rightLabel,
    required this.right,
    this.arrow = false,
  });

  final String leftLabel;
  final Widget left;
  final String rightLabel;
  final Widget right;
  final bool arrow;

  @override
  Widget build(BuildContext context) {
    Widget side(String label, Widget child) => InsetColumn(
          gap: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [child, _Label(label, size: 11, color: _muted)],
        );
    return Center(
      child: InsetRow(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        gap: 16,
        children: [
          side(leftLabel, left),
          if (arrow)
            const Padding(
              padding: EdgeInsets.only(bottom: 64),
              child: Icon(Icons.arrow_forward, size: 18, color: _muted),
            ),
          side(rightLabel, right),
        ],
      ),
    );
  }
}

class _Phone extends StatelessWidget {
  const _Phone({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _ink, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            padding: const EdgeInsets.only(top: 22, bottom: 14),
          ),
          child: Stack(
            children: [
              Positioned.fill(child: child),
              Positioned(
                top: 7,
                left: 0,
                right: 0,
                child: Center(child: _pill(32, 8)),
              ),
              Positioned(
                bottom: 5,
                left: 0,
                right: 0,
                child: Center(child: _pill(36, 3)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _pill(double width, double height) => Container(
      width: width,
      height: height,
      decoration: _rounded(_ink, radius: height / 2),
    );

BoxDecoration _rounded(Color color, {double radius = 6}) => BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
    );

Widget _bar(double? width, {Color color = _blue, double height = 18}) =>
    Container(width: width, height: height, decoration: _rounded(color));

Widget _square({double size = 36}) =>
    Container(width: size, height: size, decoration: _rounded(_blue));

Widget _sliverRow() => Container(
      height: 34,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      alignment: Alignment.centerLeft,
      child: _bar(120, height: 14),
    );

Widget _chipIf(bool condition) => ConditionalWrapper(
      condition: condition,
      wrapper: (context, child) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: _blueLight,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _blue),
        ),
        child: child,
      ),
      child: const _Label('Open'),
    );

Widget _miniList({Widget? top, bool glow = false}) {
  return Container(
    width: 86,
    height: 104,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: _line),
    ),
    clipBehavior: Clip.antiAlias,
    child: Stack(
      children: [
        InsetColumn(
          padding: const EdgeInsets.all(8),
          gap: 6,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 26,
              alignment: Alignment.center,
              decoration: _rounded(top == null ? _blueLight : _space),
              child: top,
            ),
            _bar(null, color: _blueLight, height: 14),
            _bar(null, color: _blueLight, height: 14),
            _bar(null, color: _blueLight, height: 14),
          ],
        ),
        if (glow)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 30,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_blue.withAlpha(110), _blue.withAlpha(0)],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

Widget _keyboardPhone({required bool open}) {
  return Container(
    width: 78,
    height: 110,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: _ink, width: 2),
    ),
    clipBehavior: Clip.antiAlias,
    child: InsetColumn(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 20,
          margin: const EdgeInsets.fromLTRB(8, 14, 8, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border:
                Border.all(color: open ? _blue : _line, width: open ? 2 : 1),
          ),
        ),
        const Spacer(),
        if (open)
          Container(
            height: 44,
            color: _line,
            padding: const EdgeInsets.all(5),
            child: GridView.count(
              crossAxisCount: 5,
              mainAxisSpacing: 3,
              crossAxisSpacing: 3,
              childAspectRatio: 1.6,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (var i = 0; i < 15; i++)
                  Container(decoration: _rounded(Colors.white, radius: 2)),
              ],
            ),
          ),
      ],
    ),
  );
}

Widget _button(String label) => Container(
      width: 92,
      height: 38,
      alignment: Alignment.center,
      decoration: _rounded(_blue, radius: 10),
      child: _Label(label, color: Colors.white, bold: true),
    );

Widget _card() => Container(
      width: 90,
      height: 70,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
              color: Color(0x22000000), blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: InsetColumn(
        gap: 6,
        children: [
          _bar(50, height: 12),
          _bar(36, color: _blueLight, height: 10)
        ],
      ),
    );
