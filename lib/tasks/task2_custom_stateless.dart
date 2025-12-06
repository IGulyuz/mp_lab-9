import 'package:flutter/material.dart';

class CustomTitleBox extends StatelessWidget {
  final String title;
  final double size;
  final Color color;

  const CustomTitleBox({
    super.key,
    required this.title,
    this.size = 20,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 2),
      ),
      child: Text(
        title,
        style: TextStyle(fontSize: size, color: color),
      ),
    );
  }
}

class Task2CustomStatelessDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 2 – Custom Stateless Widget")),
      body: Center(
        child: CustomTitleBox(
          title: "Hello from Custom Widget!",
          size: 28,
          color: Colors.green,
        ),
      ),
    );
  }
}
