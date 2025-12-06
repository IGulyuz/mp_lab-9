import 'package:flutter/material.dart';

// Import all task pages
import 'tasks/task1_widgets.dart';
import 'tasks/task2_custom_stateless.dart';
import 'tasks/task3_custom_stateful.dart';
import 'tasks/task4_combining_widgets.dart';
import 'tasks/task5_animated_container.dart';
import 'tasks/task6_explicit_animation.dart';
import 'tasks/task7_gesture_detector.dart';
import 'tasks/task8_themed_app.dart';
import 'tasks/task9_animated_list.dart';
import 'tasks/task10_mini_project.dart';

void main() {
  runApp(TaskMenuApp());
}

// A simple model instead of tuples (safer for older Dart versions)
class TaskItem {
  final String title;
  final Widget page;

  TaskItem(this.title, this.page);
}

class TaskMenuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TaskMenu(),
    );
  }
}

class TaskMenu extends StatelessWidget {
  // All task pages listed here
  final List<TaskItem> tasks = [
    TaskItem("Task 1: Widgets", Task1Widgets()),
    TaskItem("Task 2: Custom Stateless", Task2CustomStatelessDemo()),
    TaskItem("Task 3: Custom Stateful", Task3CustomStatefulDemo()),
    TaskItem("Task 4: Combining Widgets", Task4CombiningWidgets()),
    TaskItem("Task 5: AnimatedContainer", Task5AnimatedContainer()),
    TaskItem("Task 6: Explicit Animation", Task6ExplicitAnimation()),
    TaskItem("Task 7: GestureDetector", Task7GestureDemo()),
    TaskItem("Task 8: Themed App", Task8ThemedDemo()),
    TaskItem("Task 9: Animated List", Task9AnimatedListDemo()),
    TaskItem("Task 10: Mini Project", Task10MiniProject()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mobile Programming Tasks")),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tasks[index].title),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => tasks[index].page),
              );
            },
          );
        },
      ),
    );
  }
}
