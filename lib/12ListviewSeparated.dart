import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List empolyee = [
    {"name": "Ali", "age": 20, "Country": "Egypt"},
    {"name": "Alaa", "age": 21, "Country": "Egypt"},
    {"name": "Dodo", "age": 18, "Country": "USA"},
    {"name": "hoda", "age": 33, "Country": "France"},
    {"name": "lol", "age": 12, "Country": "German"},
    {"name": "asmaa", "age": 23, "Country": "Morroco"},
    {"name": "asmaa", "age": 23, "Country": "Morroco"},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text(" بسم الله الرحمن الرحيم")),
        body: ListView.builder(
          itemCount: empolyee.length,
          itemBuilder: (context, index) => Card(
            margin: EdgeInsets.all(10),
            color: Colors.orangeAccent.shade100,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(Icons.person, color: Colors.cyan, size: 35),
              title: Text(
                empolyee[index]["name"],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),
              subtitle: Text(
                "Age: ${empolyee[index]["age"]} | Country: ${empolyee[index]["Country"]}",
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
