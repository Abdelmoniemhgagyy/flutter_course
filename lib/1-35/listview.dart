import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
 List boxes = [
    {"name": "Box 1"},
    {"name": "Box 2"},
    {"name": "Box 3"}
  ];


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Layouts Demo")),

        body: ListView.builder(
          itemCount: boxes.length,
          itemBuilder:(context,i){
            return Text(boxes[i]["name"],style: TextStyle(fontSize: 30,color:Colors.blue ),);
          },

        )
      ),
    );
  }
}
