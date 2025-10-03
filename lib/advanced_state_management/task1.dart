import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. The State Model
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners(); // Tell listening widgets to rebuild
  }
}

// 2. Provide the model (usually in main.dart or above the screen)
// runApp(
//   ChangeNotifierProvider(
//     create: (_) => CounterModel(),
//     child: MyApp(),
//   ),
// );

// 3. Consume the model in the UI
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Counter')),
      body: Center(
        child: Consumer<CounterModel>(
          builder: (context, counter, child) => Text(
            'Count: ${counter.count}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<CounterModel>(context, listen: false).increment();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
