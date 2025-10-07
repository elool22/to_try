import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:totry/36homepage.dart';
import 'package:totry/37aboutus.dart';

class Contact extends StatelessWidget {
  @override
  const Contact({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("contact")),
      body: ListView(
        children: [
          Center(
            child: Text(
              "Contact",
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
                ).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => HomePage()),
                  (route) => false,
                );
              },
              child: Text("Go to home page(removeuntill)"),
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
                ).push(MaterialPageRoute(builder: (context) => AboutUs()));
              },
              child: Text("AboutUs"),
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: MaterialButton(
              color: Colors.blueAccent,
              textColor: Colors.black,

              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Back"),
            ),
          ),
        ],
      ),
    );
  }
}
