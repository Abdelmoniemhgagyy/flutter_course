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
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("This is a SnackBar"),
                      duration: Duration(seconds: 3),
                      // action: SnackBarAction(
                      //   label: "Go to About Page",
                      //   onPressed: () {
                      //     // Navigate to about page
                      //   },
                      // ),
                    ),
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
