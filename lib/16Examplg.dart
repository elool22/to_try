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
          title: Text("Pavlova Example"),
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildBox(
                Text(
                  "Strawberry Pavlova",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 10),

              buildBox(
                Text(
                  "Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. "
                  "Pavlova features a crisp crust and soft, light inside, topped with fruit and whipped cream.",
                  style: TextStyle(fontSize: 16, height: 1.4),
                ),
              ),

              SizedBox(height: 20),

              buildBox(
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: List.generate(
                        5,
                        (index) =>
                            Icon(Icons.star, color: Colors.amber, size: 24),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text("170 Reviews", style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: buildBox(
                      buildInfo(Icons.kitchen, "PREP:", "25 min", Colors.green),
                    ),
                  ),
                  Expanded(
                    child: buildBox(
                      buildInfo(Icons.timer, "COOK:", "1 hr", Colors.red),
                    ),
                  ),
                  Expanded(
                    child: buildBox(
                      buildInfo(Icons.restaurant, "FEEDS:", "4-6", Colors.blue),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 📌 دالة مساعدة عشان تعمل Container بنفس الشكل
  Widget buildBox(Widget child) {
    return Container(
      color: Colors.lightBlue[50],
      padding: EdgeInsets.all(8),
      child: child,
    );
  }

  // 📌 دالة مساعدة لصفوف المعلومات (Prep, Cook, Feeds)
  Widget buildInfo(IconData icon, String title, String value, Color color) {
    return Column(
      children: [
        Icon(icon, color: color),
        SizedBox(height: 4),
        Text(title),
        Text(value),
      ],
    );
  }
}
