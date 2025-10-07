import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SharedPreferences"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          MaterialButton(
            color: Colors.teal,
            textColor: Colors.white,
            onPressed: () async {
              // تخزين الاسم في SharedPreferences
              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.setString("name", "Lol");
            },
            child: const Text("Set Name"),
          ),
          MaterialButton(
            color: Colors.blueAccent,
            textColor: Colors.white,
            onPressed: () async {
              // قراءة الاسم من SharedPreferences
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? savedName = prefs.getString("name");
              print(savedName);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Name: $savedName")));
            },
            child: const Text("Print Name"),
          ),
        ],
      ),
    );
  }
}
