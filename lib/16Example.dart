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
          title: Text("FloatingActionButton Example"),
          backgroundColor: Colors.teal,
        ),

        // -------------------------
        // الـ Floating Action Button
        // -------------------------
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("FAB Pressed!");
          },
          backgroundColor: Colors.blue, // لون الزرار
          child: Icon(Icons.add), // أيقونة +
        ),

        // -------------------------
        // جسم الصفحة (محتوى قابل للسكرول)
        // -------------------------
        body: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: 30, // 30 عنصر نجرب بيهم السكرول
          itemBuilder: (context, index) {
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: Icon(Icons.star, color: Colors.teal),
                title: Text("Item ${index + 1}"),
                subtitle: Text("This is item number ${index + 1}"),
              ),
            );
          },
        ),
      ),
    );
  }
}
