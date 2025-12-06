import 'package:flutter/material.dart';

class Task6ExplicitAnimation extends StatefulWidget {
  @override
  _Task6ExplicitAnimationState createState() => _Task6ExplicitAnimationState();
}

class _Task6ExplicitAnimationState extends State<Task6ExplicitAnimation>
    with SingleTickerProviderStateMixin {
  
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    animation = Tween<double>(begin: 0, end: 200).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void startAnimation() {
    controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 6 – Explicit Animation")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return Container(
                  width: animation.value,
                  height: animation.value,
                  color: Colors.blue,
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: startAnimation,
              child: Text("Animate"),
            ),
          ],
        ),
      ),
    );
  }
}
