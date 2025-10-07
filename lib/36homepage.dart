import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:totry/37aboutus.dart';
import 'package:totry/38contact.dart';

class HomePage extends StatelessWidget {
  @override
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HomePage")),
      body: ListView(
        children: [
          Center(
            child: Text(
              "HomePage",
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
                ).push(MaterialPageRoute(builder: (context) => AboutUs()));
              },
              child: Text("Go to Page AboutUs"),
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
        ],
      ),
    );
  }
}
