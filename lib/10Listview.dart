import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(appBar: AppBar(title: Text("بسم الله")),
      body:Container(
        height: 400,
        
        child: ListView(
          scrollDirection: Axis.horizontal,
          // كده الموضوع بقا اسهل كتير انت بس هتغير الاتجاه وكمان تقدر تزود حجم
          // الكونتينر بحيث ياخد المساحة كلها عادي
          children: [
            Image.asset("assets/photo_2025-09-03_04-23-31.jpg"),
            Text("يسلام يسلام"),
           Container(width: 200,height: 150,color: Colors.blue,),
           Container(width: 200,height: 150,color: Colors.green,),
           Container(width: 200,height: 150,color: Colors.red,),
           Container(width: 200,height: 150,color: Colors.black,),
           Container(width: 200,height: 150,color: Colors.brown,),
          ],
            ),
      ),
    ),
    );
  }

}
