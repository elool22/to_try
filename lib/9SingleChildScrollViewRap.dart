import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("بسم الله")),
        body:  SingleChildScrollView( scrollDirection: Axis.vertical,
          child: Column( // ولو عملتها اكسيس هيروزينتال مع الرو هتبقي عادي برضو



            children: [
              Container(width: 100, height: 100, color: Colors.blue),
              Container(width: 100, height: 100, color: Colors.black),
              Container(width: 100, height: 100, color: Colors.green),
              Container( width: 100, height: 100,color: Color.fromARGB(255, 5, 62, 7),
              ),
              Container(width: 100, height: 100, color: Colors.blue),
                Container(width: 100, height: 100, color: Colors.black),
                Container(width: 100, height: 100, color: Colors.green),
                Container(
                  width: 100,
                  height: 100,
                  color: Color.fromARGB(255, 5, 62, 7),
                ),
              Container(
                width: 100,
                height: 100,
                color: const Color.fromARGB(255, 188, 96, 254),

              ),
            ],
          ),
        ),
      ),
    );
  }
}

// الفرق ان الراب دي لما بتلاقي المساحة مش هتكفي بتنزل لتحت انما الرو لأ
