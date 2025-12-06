import 'package:flutter/material.dart';

class CustomCounter extends StatefulWidget {
  @override
  _CustomCounterState createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int counter = 0;

  void increment() => setState(() => counter++);
  void decrement() => setState(() => counter--);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Counter: $counter", style: TextStyle(fontSize: 28)),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: decrement, child: Text("-")),
            const SizedBox(width: 20),
            ElevatedButton(onPressed: increment, child: Text("+")),
          ],
        )
      ],
    );
  }
}

class Task3CustomStatefulDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 3 – Stateful Widget")),
      body: Center(child: CustomCounter()),
    );
  }
}
