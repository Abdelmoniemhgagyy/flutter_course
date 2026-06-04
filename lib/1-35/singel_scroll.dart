import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget buildBox(Color color) {
    return Container(
      width: 50,
      height: 50,
      margin: EdgeInsets.all(10),
      color: color,
    );
  }
  Widget BuildColumnBox(){
    return Column(
                children: List.generate(
                  10,
                  (index) => buildBox(Colors.blue),
                ),
              );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Layouts Demo")),

        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(10, (index) => buildBox(Colors.red)),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  BuildColumnBox(),
                  BuildColumnBox(),
                  BuildColumnBox(),
                  BuildColumnBox(),
                  BuildColumnBox(),
                ],
              ),
              SizedBox(height: 20),

              /// 🟢 Wrap (Auto line break)
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text("Wrap (Auto Wrap)"),
              ),

              Wrap(
                spacing: 10, // مسافة أفقية
                runSpacing: 10, // مسافة بين الصفوف
                children: List.generate(
                  12,
                  (index) =>
                      Container(width: 60, height: 60, color: Colors.green),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
