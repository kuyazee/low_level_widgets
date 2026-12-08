// package:material_ui needs Flutter 3.47 or later, and this package supports 3.24.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:low_level_widgets/low_level_widgets.dart';

void main() => runApp(const MaterialApp(home: _CheckoutScreen()));

class _CheckoutScreen extends StatefulWidget {
  const _CheckoutScreen();

  @override
  State<_CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<_CheckoutScreen> {
  bool _agreed = false;
  bool _saving = false;
  bool _saved = false;

  Future<void> _placeOrder() async {
    setState(() => _saving = true);
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      _saving = false;
      _saved = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlockingOverlay(
        isBlocking: _saving,
        indicator: const CenteredLoader(size: 32),
        child: KeyboardDismisser(
          child: MaxWidthBox(
            maxWidth: 600,
            child: ScrollableColumn(
              fillViewport: true,
              padding: const EdgeInsets.all(16),
              gap: 16,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const TopSafeArea(),
                const InsetColumn(
                  gap: 8,
                  separator: Divider(height: 1),
                  children: [
                    Text('Shopping list'),
                    Text('Milk'),
                    Text('Tea'),
                  ],
                ),
                const ScrollableRow(
                  gap: 8,
                  children: [
                    CircleBox(size: 40, color: Colors.amber, child: Text('M')),
                    CircleBox(size: 40, color: Colors.teal, child: Text('T')),
                    CircleBox(size: 40, color: Colors.pink, child: Text('B')),
                  ],
                ),
                const TextField(
                  decoration: InputDecoration(labelText: 'Delivery note'),
                ),
                InsetRow(
                  gap: 8,
                  children: [
                    Checkbox(
                      value: _agreed,
                      onChanged: (value) =>
                          setState(() => _agreed = value ?? false),
                    ),
                    const Expanded(child: Text('I accept the terms')),
                  ],
                ),
                AnimatedVisibility(
                  isVisible: _saved,
                  child: const PaddedText(
                    'Order placed',
                    padding: EdgeInsets.symmetric(vertical: 8),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Spacer(),
                Disabled(
                  isDisabled: !_agreed,
                  child: PressScale(
                    onTap: _placeOrder,
                    child: const ColoredBox(
                      color: Colors.indigo,
                      child: PaddedText(
                        'Place order',
                        padding: EdgeInsets.all(16),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const BottomSafeArea(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
