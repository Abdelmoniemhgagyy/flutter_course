import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;
  List<String> listimg = [
    "images/listImg/boy.png",
    "images/listImg/mosque.png",
    "images/listImg/prayer.png",
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("القرآن الكريم", style: TextStyle(fontSize: 24)),
        ),

        body: Container(
          child: Column(
            children: [
              Container(
                height: 200,
                child: PageView(
                  children: [
                    Image(image: AssetImage("images/listImg/boy.png")),
                    Image(image: AssetImage("images/listImg/mosque.png")),
                    Image(image: AssetImage("images/listImg/prayer.png")),
                  ],
                ),
              ),
              Container(
                height: 200,
                child: PageView.builder(
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Image.asset(listimg[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
