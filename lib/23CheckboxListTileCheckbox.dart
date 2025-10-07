import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isFootball = false;
  bool _isBasketball = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("CheckboxListTile Example"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              CheckboxListTile(
                title: Text("Football ⚽"),
                subtitle: Text("الرياضة الشعبية الأولى"),
                secondary: Icon(Icons.sports_soccer),
                activeColor: Colors.green,

                value: _isFootball,
                onChanged: (val) {
                  setState(() {
                    _isFootball = val!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text("Basketball 🏀"),
                subtitle: Text("رياضة السلة الممتعة"),
                secondary: Icon(Icons.sports_basketball),
                activeColor: Colors.deepOrange,
                value: _isBasketball,
                onChanged: (val) {
                  setState(() {
                    _isBasketball = val!;
                  });
                },
              ),
              Divider(),
              Text(
                "انت اخترت: "
                "${_isFootball ? "Football, " : ""}"
                "${_isBasketball ? "Basketball" : ""}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
