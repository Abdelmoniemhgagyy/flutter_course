import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  Widget buildBox(String text) {
    return Container(
      width: 50,
      height: 50,
      alignment: Alignment.center,
      margin: EdgeInsets.all(10),
      color: Colors.red[400],
      child: Text(text),
    );
  }

  final List boxes = [
    {"name": "Box 1"},
    {"name": "Box 2"},
    {"name": "Box 3"},
    {"name": "Box 4"},
    {"name": "Box 5"},
    {"name": "Box 6"},
    {"name": "Box 7"},
    {"name": "Box 8"},
    {"name": "Box 9"},
    {"name": "Box 10"},
    {"name": "Box 11"},
    {"name": "Box 12"},
    {"name": "Box 2"},
    {"name": "Box 3"},
    {"name": "Box 4"},
    {"name": "Box 5"},
    {"name": "Box 6"},
    {"name": "Box 7"},
    {"name": "Box 8"},
    {"name": "Box 9"},
    {"name": "Box 10"},
    {"name": "Box 11"},
    {"name": "Box 12"},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Layouts Demo")),

        body: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
          ),
          itemCount: boxes.length,
          itemBuilder: (context, i) {
            return buildBox(boxes[i]["name"]);
          },
        ),
      ),
    );
  }
}
