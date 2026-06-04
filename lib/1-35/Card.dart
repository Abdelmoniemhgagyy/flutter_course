import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget buildCard(name) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text(name),
        subtitle: Text("Software Engineer"),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () {
          print("Card tapped: $name");
        },
        onLongPress: () {
          print("Card held: $name");
        },
      ),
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
          child: ListView(
            children: [
              buildCard("John Doe"),
              buildCard("Jane Smith"),
              buildCard("Bob Johnson"),
            ],
          ),
        ),
      ),
    );
  }
}
