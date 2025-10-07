import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar( title: Text ("Messi",
        style: TextStyle(
          color: Colors.lightBlueAccent,
          fontSize: 30,
          fontWeight: FontWeight.bold,

        ),
        )),
          body: Container(
            child: Image.network ("https://s.france24.com/media/display/451ed2b8-eed6-11ea-afdd-005056bf87d6/w:1280/p:16x9/messi-1805.jpg"),
            width: 300,
            height: 200,
          ),
      )
    );
  }
}
