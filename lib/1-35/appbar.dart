import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? email;
  GlobalKey<FormState> formstate = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("First App"),
          leading: Icon(Icons.favorite),
          backgroundColor: const Color.fromARGB(255, 120, 194, 255),
          centerTitle: true,
          actions: [IconButton(onPressed: () => {}, icon: Icon(Icons.list))],
        ),
        body: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          child: Text("data"),
        ),
      ),
    );
  }
}
