import 'package:flutter/material.dart';

class UserNameForm extends StatefulWidget {
  const UserNameForm({super.key});

  @override
  State<UserNameForm> createState() => _UserNameFormState();
}

class _UserNameFormState extends State<UserNameForm> {
  String _userName = ""; // state variable

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: "Enter your name",
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
              setState(() {
                _userName = value; // update as user types
              });
            },
          ),
          const SizedBox(height: 20),
          Text(
            "Current value: $_userName",
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
