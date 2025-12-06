import 'package:flutter/material.dart';

class Task7GestureDemo extends StatefulWidget {
  @override
  _Task7GestureDemoState createState() => _Task7GestureDemoState();
}

class _Task7GestureDemoState extends State<Task7GestureDemo> {
  int counter = 0;

  void onTap() => setState(() => counter++);
  void onLongPress() => setState(() => counter = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 7 – Gesture Detector")),
      body: Center(
        child: GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              "Counter: $counter",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
