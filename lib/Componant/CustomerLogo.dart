import 'package:flutter/material.dart';

class Customerlogo extends StatelessWidget {
  Customerlogo({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        width: 70,
        height: 70,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(80),
        ),
        child: Image.asset(
          "assets/photo_2025-04-15_11-42-13.jpg",
          height: 50,
          // fit:BoxFit.fill ,
        ),
      ),
    );
  }
}
