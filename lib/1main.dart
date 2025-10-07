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
        appBar: AppBar(title: Text("بسم الله" , style: TextStyle(
          color: Colors.purple,
          fontSize: 60,
          fontWeight: FontWeight.bold,
          backgroundColor: Colors.cyanAccent
        ),),),
       body: Text("افتتحناها بدري اوي  " , style: TextStyle(
        color: Color(0xff3496db), // الطريقتين ينفعوا
        fontSize: 40.3,
        fontWeight: FontWeight.w600,
        backgroundColor:  Colors.grey,

       ),),) ,
    );


  }
}
