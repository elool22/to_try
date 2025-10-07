import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Package Demo',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: PackageExample(),
    );
  }
}

class PackageExample extends StatefulWidget {
  const PackageExample({super.key});

  @override
  _PackageExampleState createState() => _PackageExampleState();
}

class _PackageExampleState extends State<PackageExample> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Package")),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: MaterialButton(
              color: Colors.greenAccent,
              textColor: Colors.black,
              onPressed: () async {
                var url = Uri.parse(
                  "https://jsonplaceholder.typicode.com/posts",
                );
                var response = await get(
                  url,
                  headers: {
                    "Accept": "application/json",
                    "User-Agent": "FlutterApp/1.0",
                  },
                );

                if (response.statusCode == 200) {
                  var responsebody = jsonDecode(response.body);
                  print(responsebody[1]["id"]);
                } else {
                  print("Error: ${response.statusCode}");
                  print(response.body);
                }
              },


              child: Text("HTTP"),
            ),
          ),
        ],
      ),
    );
  }
}
