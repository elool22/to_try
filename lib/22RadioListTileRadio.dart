import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? _anything;
  String? _a;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "lol",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          backgroundColor: Colors.lightBlueAccent,
        ),
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // يخليهم ناحية الشمال
            children: [
              Row(
                children: [
                  Radio(
                    value: "what?",
                    groupValue: _anything,
                    activeColor: Colors.greenAccent,
                    onChanged: (val) {
                      setState(() {
                        _anything = val;
                      });
                    },
                  ),
                  Text("What?"),
                ],
              ),
              Row(
                children: [
                  Radio(
                    value: "wow?",
                    groupValue: _anything,
                    activeColor: Colors.greenAccent,
                    onChanged: (val) {
                      setState(() {
                        _anything = val;
                      });
                    },
                  ),
                  Text("Wow?"),
                ],
              ),
              Row(
                children: [
                  Radio(
                    value: "oooh?",
                    groupValue: _anything,
                    activeColor: Colors.greenAccent,
                    onChanged: (val) {
                      setState(() {
                        _anything = val;
                      });
                    },
                  ),
                  Text("Oooh?"),
                ],
              ),
              Divider(),
              Text("عاوز ايه يعم انت"),
              RadioListTile<String>(
                title: Text("New"),
                subtitle: Text("ولا يا ولا"),
                secondary: Text("اتفراااااحج"),
                value: "New",
                activeColor: Colors.blue,
                groupValue: _a,
                onChanged: (val) {
                  setState(() {
                    _a = val;
                  });
                },
              ),
              RadioListTile<String>(
                title: Text("Old"),
                subtitle: Text("ولا يا ولا"),
                secondary: Text("اتفراااااحج"),
                value: "Old",
                activeColor: Colors.blue,
                groupValue: _a,
                onChanged: (val) {
                  setState(() {
                    _a = val;
                  });
                },
              ),
              Divider(),
              Text("ur مستغرب :$_anything"),
              Text("ur زمن :$_a"),
            ],
          ),
        ),
      ),
    );
  }
}
