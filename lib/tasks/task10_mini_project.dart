import 'package:flutter/material.dart';

class Task10MiniProject extends StatefulWidget {
  @override
  _Task10MiniProjectState createState() => _Task10MiniProjectState();
}

class _Task10MiniProjectState extends State<Task10MiniProject> {
  final List<bool> favorites = List.generate(5, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 10 – Mini Project")),
      body: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              title: Text("Item ${index + 1}"),
              subtitle: Text("Description of Item ${index + 1}"),
              trailing: IconButton(
                icon: Icon(
                  favorites[index] ? Icons.favorite : Icons.favorite_border,
                  color: favorites[index] ? Colors.red : null,
                ),
                onPressed: () {
                  setState(() => favorites[index] = !favorites[index]);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
