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
  bool isactive = true;
  bool ishgagy = true;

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
              Switch(
                activeColor: Colors.blue,
                // activeThumbColor: Colors.black,
                // activeTrackColor: Colors.blueAccent,
                // inactiveThumbColor: Colors.red,
                // inactiveTrackColor: Colors.redAccent,
                value: isactive,
                onChanged: (val) {
                  setState(() {
                    isactive = val;
                  });
                },
              ),
              SwitchListTile(
                title: Text("Switch List Tile"),
                subtitle: Text("Subtitle"),
                secondary: Icon(Icons.light_mode),
                activeColor: Colors.blue,
                value: ishgagy,
                onChanged: (val) {
                  setState(() {
                    ishgagy = val;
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
