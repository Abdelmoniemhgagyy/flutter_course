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
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to Home Page"),

            MaterialButton(
              color: Colors.blue,
              textColor: Colors.white,
              onPressed: () {
                scaffoldKey.currentState!.showBottomSheet(
                  (context) => Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.blue,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Choose an option",
                          style: TextStyle(fontSize: 22),
                        ),
                        Container(height: 5),
                        Text("This is a Bottom Sheet"),
                        Text("This is a Bottom Sheet"),
                      ],
                    ),
                  ),
                );
              },
              child: Text("Show Bottom Sheet"),
            ),
          ],
        ),
      ),
    );
  }
}
