import 'package:flutter/material.dart';

//Parent Widget
class GreetingManager extends StatefulWidget {
  const GreetingManager({super.key});

  @override
  State<GreetingManager> createState() => _GreetingManagerState();
}

class _GreetingManagerState extends State<GreetingManager> {
  String _name = "Guest"; // Parent holds the name

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Greeting Example")),
      body: Center(
        child: Greeting(name: _name), // Pass name down
      ),
    );
  }
}

//Child Widget
class Greeting extends StatelessWidget {
  final String name;

  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hello, $name",
      style: const TextStyle(fontSize: 24),
    );
  }
}
