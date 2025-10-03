import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. The State Model
class UserModel extends ChangeNotifier {
  String _username = "Guest";
  String get username => _username;

  void changeToAdmin() {
    _username = "Admin";
    notifyListeners(); // notify listeners about the change
  }
}

// 2. Main Entry
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: UserScreen(),
    );
  }
}

// 3. UI with Consumer
class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Example")),
      body: Center(
        child: Consumer<UserModel>(
          builder: (context, user, child) => Text(
            "Username: ${user.username}",
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<UserModel>(context, listen: false).changeToAdmin();
        },
        child: const Icon(Icons.person),
      ),
    );
  }
}
