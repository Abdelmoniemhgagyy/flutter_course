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
  TextEditingController email = TextEditingController();

  String? text;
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
              TextField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "Email",
                  labelText: "Email",
                  labelStyle: TextStyle(color: Colors.blue),
                  suffix: Icon(Icons.person),
                ),
              ),
              MaterialButton(
                onPressed: () {
                  print("$email.text");
                },
                child: Text("Print"),
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter Your Phone",
                  labelText: " Phone",
                  labelStyle: TextStyle(color: Colors.blue),
                  suffix: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                maxLength: 11,
              ),
              TextField(
                decoration: InputDecoration(
                  labelText: " Text",
                  labelStyle: TextStyle(color: Colors.blue),
                  suffix: Icon(Icons.text_fields),
                ),
                keyboardType: TextInputType.multiline,
                maxLines: 3,
                onChanged: (val) {
                  setState(() {
                    text = val;
                  });
                },
              ),
              Text("$text" ?? '', style: TextStyle(fontSize: 30)),
            ],
          ),
        ),
      ),
    );
  }
}
