import 'package:flutter/material.dart';
import '../utils/paper_rock_scissors.dart';

class PaperRockScissorsPage extends StatefulWidget {
  const PaperRockScissorsPage({super.key});

  @override
  State<PaperRockScissorsPage> createState() => _PaperRockScissorsPageState();
}

class _PaperRockScissorsPageState extends State<PaperRockScissorsPage> {
  final PaperRockScissors _game = PaperRockScissors();
  String _result = '';

  void _play(String choice) {
    setState(() => _result = _game.play(choice, _game.randomChoice()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paper Rock Scissors Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Result: $_result',
                key: const Key('resultText'),
                style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 24),
            for (final choice in PaperRockScissors.choices)
              Padding(
                padding: const EdgeInsets.all(8),
                child: ElevatedButton(
                  key: Key('${choice.toLowerCase()}Button'),
                  onPressed: () => _play(choice),
                  child: Text(choice),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
