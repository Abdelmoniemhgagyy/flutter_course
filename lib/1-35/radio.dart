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
  String? country;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("First App")),
        body: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          child: ListView(
            children: [
              Text("How are you ?.."),
              RadioListTile(
                title: Text("Syria"),
                value: "syria",
                groupValue: country,

                onChanged: (val) {
                  setState(() {
                    country = val;
                  });
                },
              ),
              RadioListTile(
                title: Text("Egypt"),

                value: "Egypt",
                groupValue: country,
                onChanged: (val) {
                  setState(() {
                    country = val;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
