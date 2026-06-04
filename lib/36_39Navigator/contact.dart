import 'package:first_app/homepage.dart';
import 'package:flutter/material.dart';

class Contact extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contact Us")),
      body: Center(
        child: Container(
          child: Column(
            children: [
              Text("This is a simple app to learn flutter"),
              MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => HomePage()),
                    (route) => false,
                  );
                },
                child: Text("Go to Home Page By Push"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
