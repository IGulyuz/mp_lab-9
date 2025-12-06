import 'package:flutter/material.dart';

class Task9AnimatedListDemo extends StatefulWidget {
  @override
  _Task9AnimatedListDemoState createState() => _Task9AnimatedListDemoState();
}

class _Task9AnimatedListDemoState extends State<Task9AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();
  final List<int> items = [];

  void addItem() {
    final int index = items.length;
    items.add(index);
    _listKey.currentState!.insertItem(index);
  }

  void removeItem(int index) {
    final removedItem = items.removeAt(index);
    _listKey.currentState!.removeItem(
      index,
      (context, animation) {
        return SizeTransition(
          sizeFactor: animation,
          child: ListTile(
            title: Text("Removed Item $removedItem"),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 9 – Animated List")),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: addItem,
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: items.length,
        itemBuilder: (context, index, animation) {
          return SizeTransition(
            sizeFactor: animation,
            child: ListTile(
              title: Text("Item ${items[index]}"),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () => removeItem(index),
              ),
            ),
          );
        },
      ),
    );
  }
}
