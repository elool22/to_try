import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3, // عدد التابات
        child: Scaffold(
          appBar: AppBar(
            title: Text("TabBar Example"),
            centerTitle: true,
            backgroundColor: Colors.blue,
            bottom: TabBar(
              indicatorColor: Colors.white, // لون المؤشر
              indicatorWeight: 3, // سمك المؤشر

              labelColor: Colors.amber[400],
              unselectedLabelColor: Colors.black,
              tabs: [
                Tab(
                  iconMargin: EdgeInsets.all(8),
                  icon: Icon(Icons.home),
                  text: "Home",
                ),
                Tab(icon: Icon(Icons.star), text: "Favorites"),
                Tab(icon: Icon(Icons.settings), text: "Settings"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              Center(
                child: Text("الصفحة الرئيسية", style: TextStyle(fontSize: 22)),
              ),
              Center(
                child: Text("الصفحة المفضلة", style: TextStyle(fontSize: 22)),
              ),
              Center(
                child: Text("الصفحة الإعدادات", style: TextStyle(fontSize: 22)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
