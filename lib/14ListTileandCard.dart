import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // يشيل العلامة الحمراء فوق
      home: Scaffold(
        appBar: AppBar(
          title: Text("ListTile Card "),
          backgroundColor: Colors.blue,
        ),
        body: ListView(
          padding: EdgeInsets.all(9),

          children: [

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(

                leading: Icon(Icons.person, color: Colors.blue, size: 35),

                title: Text("Ali Osama",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Flutter Developer"),
                trailing: Icon(Icons.arrow_forward_ios, size: 18),

                onTap: () {
                  print("Ali Osama Card Clicked");
                },
              ),
            ),
            SizedBox(height: 10),
            Card(
              color: Colors.amberAccent,// لكن هنا بتحدد الحواف بالظبط زي ما انت عاملها

              elevation: 5 ,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                // tileColor: Colors.red, دي بتحدد البتاع كله
                isThreeLine: true,
                leading: CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                  child: Icon(Icons.email, color: const Color.fromARGB(255, 44, 147, 238)),
                ),
                title: Text("E-mail",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text("ali@example.com"),
                trailing: Icon(Icons.send, color: Colors.green),
                onTap: () {
                  print("Email Card Clicked!");
                },
              ),
            ),
            SizedBox(height: 10),
            Card(

              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.orange, size: 30),
                title: Text("Phone",style: TextStyle(fontSize: 18 ,fontWeight: FontWeight.bold),),
                subtitle: Text("+20 123 456 7790" ),
                trailing: Icon(Icons.call, color: Colors.orange),
                onTap: () {
                  print("Phone Card Clicked!");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
