// Navigator is a widget that manages a stack of Route objects and provides methods for managing the stack, like push and pop. It is used to navigate between different screens in a Flutter app.
// push
// pushReplacement
// pushAndRemoveUntil
// pop
// pushNamed
// pushNamedAndRemoveUntil
// popAndPushNamed



import 'package:flutter/material.dart';
import 'package:first_app/homepage.dart';
import 'package:first_app/contact.dart';
import 'package:first_app/aboutpage.dart';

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
      home: HomePage(),
      routes: {
        "home": (context) => HomePage(),
        "contact": (context) => Contact(),
        "about": (context) => About(),
      },
      );
  }
}

