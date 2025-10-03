import 'package:flutter/material.dart';

class ColorBoxPage extends StatefulWidget {
  const ColorBoxPage({super.key});

  @override
  State<ColorBoxPage> createState() => _ColorBoxPageState();
}

class _ColorBoxPageState extends State<ColorBoxPage> {
  Color _boxColor = Colors.grey; // default color

  void _changeColor(Color color) {
    setState(() {
      _boxColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Color Box")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 200,
              height: 200,
              color: _boxColor,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.red),
                  child: const Text("Red"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.green),
                  child: const Text("Green"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.blue),
                  child: const Text("Blue"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
