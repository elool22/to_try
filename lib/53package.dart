import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:convert';
import 'package:awesome_dialog/awesome_dialog.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Package Demo',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: PackageExample(),
    );
  }
}

class PackageExample extends StatefulWidget {
  @override
  _PackageExampleState createState() => _PackageExampleState();
}

class _PackageExampleState extends State<PackageExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Package")),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: MaterialButton(
              color: Colors.greenAccent,
              textColor: Colors.black,
              onPressed: () {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.info,
                  animType: AnimType.scale,
                  title: 'Warning?',
                  desc: 'are you sure for Confirm this?.............',
                  btnCancelOnPress: () {},
                  btnOkOnPress: () {
                    print("Good");
                  },
                )..show();
              },
              child: Text("Showdialog"),
            ),
          ),
        ],
      ),
    );
  }
}
