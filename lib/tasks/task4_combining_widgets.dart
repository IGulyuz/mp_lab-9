import 'package:flutter/material.dart';
import 'task2_custom_stateless.dart';
import 'task3_custom_stateful.dart';

class Task4CombiningWidgets extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 4 – Combining Widgets")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTitleBox(
              title: "Combined Widgets",
              size: 26,
              color: Colors.purple,
            ),
            SizedBox(height: 30),
            CustomCounter(),
          ],
        ),
      ),
    );
  }
}
