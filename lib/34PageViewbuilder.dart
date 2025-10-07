import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PageViewBuilderExample(),
    );
  }
}

class PageViewBuilderExample extends StatelessWidget {
  final List<String> pages = ["Page A", "Page B", "Page C", "Page D"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PageView.builder Example"),
        backgroundColor: Colors.deepPurple,
      ),
      body:
       PageView.builder(
        itemCount: pages.length, // عدد الصفحات
        itemBuilder: (context, index) {
          return Container(
            color: Colors
                .primaries[index % Colors.primaries.length], // ألوان مختلفة
            child: Center(
              child: Text(
                pages[index]

              ),
            ),
          );
        },
      ),
    );
  }
}
