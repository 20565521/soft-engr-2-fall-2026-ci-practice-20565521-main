import 'package:flutter/material.dart';
import '../utils/increment.dart';

class IncrementPage extends StatefulWidget {
  const IncrementPage({super.key});

  @override
  State<IncrementPage> createState() => _IncrementPageState();
}

class _IncrementPageState extends State<IncrementPage> {
  final Increment _counter = Increment();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Increment Page')),
      body: Center(
        child: Text(
          '${_counter.value}',
          key: const Key('counterText'),
          style: const TextStyle(fontSize: 48),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('incrementButton'),
        onPressed: () => setState(_counter.increment),
        child: const Icon(Icons.add),
      ),
    );
  }
}
