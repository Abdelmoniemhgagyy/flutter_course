import 'package:flutter/material.dart';
import 'package:first_app/aboutpage.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: Container(
          child: Column(
            children: [
              Text("Welcome to Home Page"),
              Padding(padding: EdgeInsets.all(8)),
              MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => About()));
                },
                child: Text("Go to About Page"),
              ),
              MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  Navigator.of(context).pushNamed("contact");
                },
                child: Text("Go to Contact Page"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
