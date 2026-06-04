import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget buildExpanded(String name, Color color, [int? flex]) {
    return Expanded(
      flex: flex ?? 1,
      child: Container(
        padding: EdgeInsets.all(10),
        child: Text(name),
        color: color,
        alignment: Alignment.center,
        height: 80,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("First App")),
        body: Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  color: Colors.grey[500],
                ),
                child: Text(
                  "Abdelmoniem Hgagy",
                  style: TextStyle(fontSize: 20),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 5),
                margin: EdgeInsets.symmetric(vertical: 20),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  color: const Color.fromARGB(255, 216, 244, 255),
                ),
                child: Text(
                  "Abdelmoniem Hgagy Abdelmoniem HgagyAbdelmoniem HgagyAbdelmoniem HgagyAbdelmoniem HgagyAbdelmoniem HgagyAbdelmoniem HgagyAbdelmoniem Hgagy",
                  style: TextStyle(
                    fontSize: 14,
                    color: const Color.fromARGB(255, 150, 150, 150),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 5),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  color: const Color.fromARGB(255, 216, 244, 255),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ...List.generate(
                          5,
                          (index) => Icon(
                            Icons.star,
                            size: 18,
                            color: const Color.fromARGB(255, 255, 239, 57),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "170 Reviews",
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color.fromARGB(255, 150, 150, 150),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 5),
                alignment: Alignment.center,
                margin: EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  color: const Color.fromARGB(255, 216, 244, 255),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.restaurant, color: Colors.grey),
                        Text("PREP"),
                        Text("25 min"),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.kayaking, color: Colors.grey),
                        Text("PREP"),
                        Text("25 min"),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.local_fire_department, color: Colors.grey),
                        Text("PREP"),
                        Text("25 min"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
