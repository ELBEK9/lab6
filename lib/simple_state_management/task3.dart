import 'package:flutter/material.dart';

class VisibilityTogglePage extends StatefulWidget {
  const VisibilityTogglePage({super.key});

  @override
  State<VisibilityTogglePage> createState() => _VisibilityTogglePageState();
}

class _VisibilityTogglePageState extends State<VisibilityTogglePage> {
  bool _isVisible = true; // state variable

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible; // flip the value
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Visibility Toggle")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isVisible)
              const Text(
                "Hello, I’m visible!",
                style: TextStyle(fontSize: 20),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _toggleVisibility,
              child: Text(_isVisible ? "Hide Text" : "Show Text"),
            ),
          ],
        ),
      ),
    );
  }
}
