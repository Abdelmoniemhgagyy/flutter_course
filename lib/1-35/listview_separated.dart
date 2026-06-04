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
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Layouts Demo")),

        body: ListView.separated(
          itemCount: boxes.length,
          itemBuilder: (context, i) {
            return buildBox(boxes[i]["name"]);
          },
          separatorBuilder: (context, i) {
            return Divider(
              color: i.isEven ? Colors.red : Colors.blue,
              thickness: 2,
              height: 5,
            );
          },
        ),
      ),
    );
  }
}
