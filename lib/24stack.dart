import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Stack"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(color: Colors.blueAccent, width: 200, height: 200),
              Container(color: Colors.greenAccent, width: 150, height: 150),
              Positioned(
                top: 2,
                right: 2,
                child: Container(color: Colors.purple, width: 50, height: 50),
              ),
              Positioned(top: 2, left: 0, child: Icon(Icons.star, size: 30)),

              Positioned(
                bottom: 10,
                right: 10,
                child: Text(
                  "Bottom Right",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Text("Lol", style: TextStyle(color: Colors.black45)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
