import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "بسم الله",
            style: TextStyle(
              color: const Color.fromARGB(255, 225, 223, 225),
              fontSize: 60,
              fontWeight: FontWeight.bold,
              backgroundColor: Colors.cyanAccent,
            ),
          ),
        ),
        // لو هتعمل ديكوريشن في الكونتينر يبقي لازم تحط الكولور جواه مينفعش برا
        body: Container(
          decoration:BoxDecoration(
            color: const Color.fromARGB(255, 168, 157, 157),
            borderRadius: BorderRadius.all(Radius.circular(3000)),
            border: Border.all(color: Colors.black , width: 9),
            boxShadow: [
              BoxShadow(
                color: Colors.red , offset: Offset(1, 5),blurRadius: 10 , spreadRadius: 16

              ),
             BoxShadow(
                color: Colors.red , offset: Offset(-20, 7),blurRadius: 22 , spreadRadius: 7,
             )
           ]
          ),
          width: 250,
          height: 100,

          alignment: Alignment.center,
          padding: EdgeInsets.all(25), // تباعد داخلي
          margin: EdgeInsets.all(60), // خارجي
          child: Text(
            "Elool",

            style: TextStyle(
              color: Color.fromARGB(255, 0, 0, 0),
              fontSize: 20.3,
              fontWeight: FontWeight.w600
            ),
          ),
        ),
      ),
    );
  }
}
