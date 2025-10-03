import 'package:flutter/material.dart';

//Parent Widget
class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});

  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false; // Parent holds the state

  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue; // Update state
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Parent-Child Switch Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('The Switch is: ${_isActive ? "ON" : "OFF"}'),
            InteractiveSwitch(
              isActive: _isActive,
              onChanged: _handleSwitchChanged, // Pass callback to child
            ),
          ],
        ),
      ),
    );
  }
}

//Child Widget
class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged, // Child calls parent’s function
    );
  }
}
