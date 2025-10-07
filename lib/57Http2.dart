import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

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
  List data = [];
  bool isLoading = false;
  String errorMessage = '';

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
              onPressed: isLoading ? null : _fetchData,
              child: isLoading
                  ? CircularProgressIndicator(color: Colors.black)
                  : Text("HTTP"),
            ),
          ),
          if (errorMessage.isNotEmpty)
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                errorMessage,
                style: TextStyle(color: Colors.red.shade800),
              ),
            ),
          ...List.generate(
            data.length,
            (index) => Card(
              child: ListTile(
                title: Text("Post ID: ${data[index]['id']}"),
                subtitle: Text(
                  "${data[index]['title']}",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _fetchData() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      var response = await http
          .get(
            Uri.parse("https://jsonplaceholder.typicode.com/posts"),
            headers: {
              'User-Agent':
                  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
              'Accept': 'application/json, text/plain, */*',
              'Accept-Language': 'en-US,en;q=0.9',
              'Accept-Encoding': 'gzip, deflate, br',
              'Connection': 'keep-alive',
              'Upgrade-Insecure-Requests': '1',
            },
          )
          .timeout(Duration(seconds: 10));

      if (response.statusCode == 200) {
        List responsebody = jsonDecode(response.body);
        setState(() {
          data.clear();
          data.addAll(responsebody);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = "Error: ${response.statusCode}";
          isLoading = false;
        });
        print("Error: ${response.statusCode}");
        print("Body: ${response.body}");
      }
    } catch (e) {
      setState(() {
        errorMessage = "Network error: $e";
        isLoading = false;
      });
      print("Exception: $e");
    }
  }
}
