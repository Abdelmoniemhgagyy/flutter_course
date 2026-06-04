import 'package:first_app/homepage.dart';
import 'package:first_app/contact.dart';
import 'package:flutter/material.dart';

class About extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Us")),
      body: Center(
        child: Container(
          child: Column(
            children: [
              Text("This is a simple app to learn flutter"),
              MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => HomePage()));
                },
                child: Text("Go to Home Page By Push"),
              ),
              MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                child: Text("Go to Home Page By Push Repacement"),
              ),
              MaterialButton(
                color: const Color.fromARGB(255, 127, 255, 22),
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => Contact()));
                },
                child: Text("Contact Us"),
              ),
              MaterialButton(
                color: const Color.fromARGB(255, 243, 33, 33),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Back"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
