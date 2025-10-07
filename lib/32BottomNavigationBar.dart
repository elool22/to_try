import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNavExample(),
    );
  }
}

class BottomNavExample extends StatefulWidget {
  @override
  _BottomNavExampleState createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int _currentIndex = 0; // عشان نعرف انهي أيقونة متعلم عليها
  final List<Widget> _pages = [
    Center(child: Text("Home Page", style: TextStyle(fontSize: 22))),
    Center(child: Text("Search Page", style: TextStyle(fontSize: 22))),
    Center(child: Text("Profile Page", style: TextStyle(fontSize: 22))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BottomNavigationBar Example"),
        backgroundColor: Colors.blue,
      ),
      body: _pages[_currentIndex], // بيعرض الصفحة اللي متعلم عليها
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex, // التاب اللي واقف عليه دلوقتي
        backgroundColor: Colors.amberAccent[50],
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.amber,




        selectedIconTheme: IconThemeData(
          size: 25,
        ),



        onTap: (index) {
          setState(() {
            _currentIndex = index; // يغير الصفحة لما تدوس
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
