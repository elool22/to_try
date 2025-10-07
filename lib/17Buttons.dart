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
          title: Text("Buttons Example"),
          backgroundColor: Colors.teal,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ElevatedButton
            Container(
              color: Colors.lightBlue[100],
              padding: EdgeInsets.all(8),
              child: ElevatedButton(
                onPressed: () {
                  print("Elevated Button Pressed");
                },
                child: Text("Elevated Button"),
              ),
            ),

            SizedBox(height: 20),

            // TextButton
            Container(
              color: Colors.lightBlue[100],
              padding: EdgeInsets.all(8),
              child: TextButton(
                onPressed: () {
                  print("Text Button Pressed");
                },
                child: Text("Text Button"),
              ),
            ),

            SizedBox(height: 20),

            // OutlinedButton
            Container(
              color: Colors.lightBlue[100],
              padding: EdgeInsets.all(8),
              child: OutlinedButton(
                onPressed: () {
                  print("Outlined Button Pressed");
                },
                child: Text("Outlined Button"),
              ),
            ),

            SizedBox(height: 20),

            // IconButton
            Container(
              color: Colors.lightBlue[100],
              padding: EdgeInsets.all(8),
              child: IconButton(
                icon: Icon(Icons.thumb_up),
                color: Colors.teal,
                onPressed: () {
                  print("Icon Button Pressed");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
