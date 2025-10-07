import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Drawer"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),

      // هنا القائمة الجانبية
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // عشان الهيدر يبدأ من فوق خالص
          children: [
            // الهيدر بتاع القائمة
            UserAccountsDrawerHeader(

              accountName: Text("Ali Osama"),
              accountEmail: Text("ali@example.com"),
              currentAccountPicture: CircleAvatar(

                backgroundColor: Colors.teal,
                child: Text(
                  "A",


                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              decoration: BoxDecoration(color: Colors.blueAccent),
            ),

            // عناصر القائمة
            ListTile(
              leading: Icon(Icons.home, color: Colors.blue),
              title: Text("Home"),
              onTap: () {
                print("Home clicked");
                Navigator.pop(context); // يقفل الـ Drawer بعد الاختيار
              },
            ),
            ListTile(
              leading: Icon(Icons.settings, color: Colors.green),
              title: Text("Settings"),
              onTap: () {
                print("Settings clicked");
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text("Logout"),
              onTap: () {
                print("Logout clicked");
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: Text(
          "Swipe من الشمال عشان تفتح الـ Drawer",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
