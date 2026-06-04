import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("القرآن الكريم", style: TextStyle(fontSize: 24)),
        ),

        body: Container(
          child: Column(
            children: [
              customTitle(title:"القرآن الكريم"),
              customTitle(title:"الحديث الشريف"),
            ],
          ),
        ),
      ),
    );
  }
}

class customTitle extends StatelessWidget {
  String? title;
  customTitle({this.title});
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(children: [Text(title!, style: TextStyle(fontSize: 24))]),
    );
  }
}
