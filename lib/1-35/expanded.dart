import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget buildExpanded(String name, Color color, [int? flex]) {
    return Expanded(
      flex: flex ?? 1,
      child: Container(
        padding: EdgeInsets.all(10),
        child: Text(name),
        color: color,
        alignment: Alignment.center,
        height: 80,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("First App")),
        body: Container(
          child: Row(
            children: [
              buildExpanded("John Doe", Colors.green, 3),
              buildExpanded("Jane Smith", Colors.blue),
              buildExpanded("Bob Johnson", Colors.red, 1),
            ],
          ),
        ),
      ),
    );
  }
}
