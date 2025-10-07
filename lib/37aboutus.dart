import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:totry/36homepage.dart';
import 'package:totry/38contact.dart';

class AboutUs extends StatelessWidget {
  @override
  const AboutUs({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("about us")),
      body: ListView(
        children: [
          Center(
            child: Text(
              "About Us",
              style: TextStyle(fontSize: 30),
              textAlign: TextAlign.center,
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: MaterialButton(
              color: Colors.blueAccent,
              textColor: Colors.black,

              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => HomePage()));
              },
              child: Text("Go to home page"),
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: MaterialButton(
              color: Colors.blueAccent,
              textColor: Colors.black,

              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Contact()));
              },
              child: Text("Go to Contact"),
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: MaterialButton(
              color: Colors.blueAccent,
              textColor: Colors.black,

              onPressed: () {
                Navigator.of(
                  context).pop();

              },
              child: Text("Go Back"),
            ),
          ),
        ],
      ),
    );
  }
}
