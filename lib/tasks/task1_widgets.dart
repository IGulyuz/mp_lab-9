import 'package:flutter/material.dart';

class Task1Widgets extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 1 – Widgets")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Row Example", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 60, height: 60, color: Colors.red),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),
            SizedBox(height: 20),

            Text("Column Example", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 60, height: 60, color: Colors.blue),
                SizedBox(height: 10),
                Container(width: 60, height: 60, color: Colors.orange),
              ],
            ),
            SizedBox(height: 20),

            Text("Wrap Example", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                Container(width: 60, height: 60, color: Colors.purple),
                Container(width: 60, height: 60, color: Colors.yellow),
                Container(width: 60, height: 60, color: Colors.teal),
                Container(width: 60, height: 60, color: Colors.pink),
              ],
            ),
          ],
        ),
      ),
    );
  }
}