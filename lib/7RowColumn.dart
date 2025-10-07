import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(appBar: AppBar(title: Text("بسم الله")),
      body:
      Container(
        width: 400,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,

       children:
       [
        Text(" ولا يا ولا"),
        Container( width: 100,height: 100,color: Colors.cyanAccent ),
        Image.asset("assets/photo_2025-09-03_04-23-31.jpg"),
       ],
      ),
      ),
      ));

  }

}
