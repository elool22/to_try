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
          title: Text("Expanded Example"),
          backgroundColor: const Color.fromARGB(255, 56, 187, 199),
        ),
        body: Column(
          children: [
            // مثال جوه Row
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    color: Colors.red,
                    child: Center(child: Text("1")),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 60,
                      color: Colors.green,
                      child: Center(child: Text("2 (flex:2)")),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 60,
                      color: Colors.blue,
                      child: Center(child: Text("3 (flex:1)")),
                    ),
                  ),
                    Expanded(
                    flex: 1,
                    child: Container(
                      height: 60,
                      color: const Color.fromARGB(255, 217, 193, 14),
                      child: Center(child: Text("3 (flex:1)")),
                    ),
                  ),
                    Expanded(
                    flex: 1,
                    child: Container(
                      height: 60,
                      color: Colors.blue,
                      child: Center(child: Text("3 (flex:1)")),
                    ),
                  ),
                    Expanded(
                    flex: 1,
                    child: Container(
                      height: 60,
                      color: const Color.fromARGB(255, 68, 84, 96),
                      child: Center(child: Text("3 (flex:1)")),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // مثال جوه Column
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.orange,
                      child: Center(child: Text("Top (flex:1)")),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.purple,
                      child: Center(child: Text("Bottom (flex:2)")),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
