import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Center(
              child: Text(
                "Hello World",
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
            ),
            Icon(Icons.heart_broken, color: Colors.amber),
            Text(
              "Goodbye World",
              style: TextStyle(color: Colors.blue, fontSize: 40),
            ),
          ],
        ),
      ),
    );
  }
}
 //chuot phai vao text ->refactor -> center

