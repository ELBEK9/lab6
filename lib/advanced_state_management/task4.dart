import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. Theme State Model
class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
}

// 2. Main Entry
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, child) {
        return MaterialApp(
          theme: themeModel.isDarkMode ? ThemeData.dark() : ThemeData.light(),
          home: const ThemeSwitcherScreen(),
        );
      },
    );
  }
}

// 3. UI with Switch
class ThemeSwitcherScreen extends StatelessWidget {
  const ThemeSwitcherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Theme Switcher")),
      body: Center(
        child: Consumer<ThemeModel>(
          builder: (context, themeModel, child) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Light"),
              Switch(
                value: themeModel.isDarkMode,
                onChanged: (value) {
                  themeModel.toggleTheme(value);
                },
              ),
              const Text("Dark"),
            ],
          ),
        ),
      ),
    );
  }
}
