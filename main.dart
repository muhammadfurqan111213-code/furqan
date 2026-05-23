import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Stateless vs Stateful'),
          backgroundColor: Colors.blue,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. STATLESS WIDGET EXAMPLE
              MyStatelessCard(
                title: 'I am Stateless',
                description: 'My data is passed in once. I cannot change myself from the inside.',
              ),
              SizedBox(height: 20),
              
              // 2. STATEFUL WIDGET EXAMPLE
              MyStatefulCounterCard(),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 1. STATELESS WIDGET
// ==========================================
class MyStatelessCard extends StatelessWidget {
  // These variables are final because a Stateless Widget cannot change its properties.
  final String title;
  final String description;

  const MyStatelessCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(description),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2. STATEFUL WIDGET
// ==========================================
class MyStatefulCounterCard extends StatefulWidget {
  const MyStatefulCounterCard({super.key});

  // A Stateful widget splits into two classes. This is the configuration class.
  @override
  State<MyStatefulCounterCard> createState() => _MyStatefulCounterCardState();
}

// This is the actual State class where the internal data lives.
class _MyStatefulCounterCardState extends State<MyStatefulCounterCard> {
  // This variable can change!
  int _counter = 0;

  void _incrementCounter() {
    // setState notifies the Flutter framework that something changed, 
    // causing this specific widget to rebuild.
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'I am Stateful',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Clicking the button triggers setState(), forcing me to redraw with the new count.'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Current Count: $_counter',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: _incrementCounter,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Add 1', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
          ),
        ),
    );
  }
}
