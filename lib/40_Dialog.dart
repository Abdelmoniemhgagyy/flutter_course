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
    return MaterialApp(home: Homepage());
  }
}

class Homepage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: Container(
          child: Column(
            children: [
              Text("Welcome to Home Page"),
              MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (c) {
                      return AlertDialog(
                        title: Text("Alert"),
                        content: Text("Do you want to go to about page?"),
                        actions: [
                          TextButton(onPressed: () {}, child: Text("Yes")),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text("No"),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text("Go to About Page"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
