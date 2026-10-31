import 'package:flutter/material.dart';
import '../utils/convert.dart';

class ConvertPage extends StatefulWidget {
  const ConvertPage({super.key});

  @override
  State<ConvertPage> createState() => _ConvertPageState();
}

class _ConvertPageState extends State<ConvertPage> {
  final Convert _convert = Convert();
  final TextEditingController _controller = TextEditingController();
  double _result = 0;

  void _apply(double Function(double) fn) {
    final value = double.tryParse(_controller.text);
    if (value == null) return;
    setState(() => _result = fn(value));
  }

  String get _display => _result == _result.roundToDouble()
      ? _result.toInt().toString()
      : _result.toString();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Convert Page')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(_display,
                key: const Key('resultText'),
                style: const TextStyle(fontSize: 48)),
            TextField(
              key: const Key('inputField'),
              controller: _controller,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: const Key('milesToYardsButton'),
              onPressed: () => _apply(_convert.milesToYards),
              child: const Text('Miles to Yards'),
            ),
            ElevatedButton(
              key: const Key('yardsToFeetButton'),
              onPressed: () => _apply(_convert.yardsToFeet),
              child: const Text('Yards to Feet'),
            ),
            ElevatedButton(
              key: const Key('feetToInchesButton'),
              onPressed: () => _apply(_convert.feetToInches),
              child: const Text('Feet to Inches'),
            ),
          ],
        ),
      ),
    );
  }
}
