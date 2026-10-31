import 'package:flutter/material.dart';
import 'screens/increment_page.dart';
import 'screens/convert_page.dart';
import 'screens/paper_rock_scissors_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HW 6',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _go(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _go(context, const IncrementPage()),
              child: const Text('Increment Page'),
            ),
            ElevatedButton(
              onPressed: () => _go(context, const ConvertPage()),
              child: const Text('Convert Page'),
            ),
            ElevatedButton(
              onPressed: () => _go(context, const PaperRockScissorsPage()),
              child: const Text('Paper Rock Scissors Page'),
            ),
          ],
        ),
      ),
    );
  }
}
