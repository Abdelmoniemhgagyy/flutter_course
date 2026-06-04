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
  String? email;
  GlobalKey<FormState> formstate = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("First App")),
        body: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          child: Form(
            key: formstate,
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(label: Text("Email")),
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "الخانة فاضيه يا صاحبي";
                    }
                  },

                  onSaved: (val) {
                    email = val;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(label: Text("Password")),
                  obscureText: true,
                ),
                SizedBox(height: 10),
                MaterialButton(
                  color: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  onPressed: () {
                    formstate.currentState!.validate();
                    formstate.currentState!.save();
                    print(email);
                  },
                  child: Text("Confirm", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
