import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget iconBuild() {
    return Icon(Icons.join_left_sharp, size: 100, color: Colors.blue);
  }

  Widget iconBtnBuild() {
    return IconButton(
      onPressed: () => print("Hgagy"),
      iconSize: 100,
      icon: Icon(Icons.join_right_sharp, color: Colors.blue),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("First App")),
        body: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          alignment: Alignment.centerRight,
          child: ListView(children: [iconBuild(), iconBtnBuild()]),
        ),
      ),
    );
  }
}
