import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("First App")),
        body: Container(
          width : 200 ,
          height : 200 ,
          padding: EdgeInsets.all(40) ,
          margin:EdgeInsets.all(20),
          alignment: Alignment.centerRight,
          decoration : BoxDecoration(
            color : Colors.red ,
            border : Border.all(color: Colors.black, width: 2),
            borderRadius:BorderRadius.all(Radius.circular(20)),
            boxShadow: [BoxShadow(color: Colors.black, blurRadius: 10, offset: Offset(5, 5))]
        ),
        child : Text("Hello World", style: TextStyle(fontSize: 20, color: Colors.white),),
        ),
        )
      );
  }
}
