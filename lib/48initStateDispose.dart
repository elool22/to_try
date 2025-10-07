import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: CounterPage());
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;
  Timer? timer;

  // بيتنفذ أول ما الصفحة تتحمل
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        counter++;
      });
    });
    print("initState called ✅");
  }

  // بيتنفذ لما الصفحة تتقفل
  @override
  void dispose() {
    timer?.cancel(); // نوقف التايمر
    print("dispose called ❌");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("initState & dispose Example")),
      body: Center(
        child: Text("Counter: $counter", style: TextStyle(fontSize: 28)),
      ),
    );
  }
}
