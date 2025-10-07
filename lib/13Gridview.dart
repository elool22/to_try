import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<String> names = [
    "Wael", "Shady", "Mohand", "Osama",
    "Mohmmad", "Thaer", "Yaser", "Basel"
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Title")),
        body:
        Container(
          height: 400,
       child:
          GridView.builder(
            
          scrollDirection: Axis.horizontal,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // عمودين
            crossAxisSpacing: 10, // فاصل عرضي
            mainAxisSpacing:10 , // فاصل طولي
            childAspectRatio: 2, // تتحكم في الطول/العرض
          ),
          itemCount: names.length,
          itemBuilder: (context, index) {
            return Container(
              color: index % 2 == 0 ? Colors.red : Colors.green,
              alignment: Alignment.center,
              child: Text(
                names[index],
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            );

          },
        ),
      ),
    ));
  }
}
