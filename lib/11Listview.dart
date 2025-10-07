import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  List empolyee = [
    {
      "name":"Ali", "age":20 , "Country":"egypt"
    },
    {
      "name":"alaa", "age":21 , "Country":"egypt"
    },
    {
      "name":"dodo", "age":18 , "Country":"USA"
    }

  ];

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("بسم الله")),
        body: Container(
          height: 400,

          child: ListView.builder(
            itemCount: empolyee.length, // او اي رقم براحتك
            itemBuilder: (context, index) => Container(
              color: Colors.orangeAccent,
              height: 401,
              child: Text(empolyee[index]["name"],
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w800 , fontSize: 29,color: Colors.cyan),
              ),

            ),
            // كده الموضوع بقا اسهل كتير انت بس هتغير الاتجاه وكمان تقدر تزود حجم
            // الكونتينر بحيث ياخد المساحة كلها عادي

          ),
        ),
      ),
    );
  }
}
