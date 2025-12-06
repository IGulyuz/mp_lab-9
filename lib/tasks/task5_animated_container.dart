import 'package:flutter/material.dart';

class Task5AnimatedContainer extends StatefulWidget {
  @override
  _Task5AnimatedContainerState createState() => _Task5AnimatedContainerState();
}

class _Task5AnimatedContainerState extends State<Task5AnimatedContainer> {
  bool toggled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 5 – AnimatedContainer")),
      body: Center(
        child: GestureDetector(
          onTap: () => setState(() => toggled = !toggled),
          child: AnimatedContainer(
            duration: Duration(seconds: 1),
            width: toggled ? 200 : 100,
            height: toggled ? 200 : 100,
            decoration: BoxDecoration(
              color: toggled ? Colors.orange : Colors.blue,
              borderRadius: BorderRadius.circular(toggled ? 40 : 8),
            ),
          ),
        ),
      ),
    );
  }
}
