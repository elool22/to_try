import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // controller عشان نعرف النص اللي المستخدم كتبه
  final TextEditingController _controller = TextEditingController();

  final TextEditingController _c = TextEditingController();

  String _result = "";
  int? _r;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("TextField Example"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                maxLength: 18,
                controller: _controller, // بيربط التكست فيلد بالكنترولر
                decoration: InputDecoration(
                  labelText: "اسمك",
                  hintText: "اكتب هنا...",
                  prefixIcon: Icon(Icons.person, color: Colors.blue),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.greenAccent),
                  ),
                ),
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  print("اللي اتكتب: $value");
                },
                onSubmitted: (value) {
                  setState(() {
                    _result = value;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                maxLength: 11,
                controller: _c, // بيربط التكست فيلد بالكنترولر
                decoration: InputDecoration(
                  labelText: "phone number",
                  hintText: "....",
                  prefixIcon: Icon(Icons.call, color: Colors.green),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.greenAccent),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (val) {
                  print("اللي اتكتب: $val");
                },
                onSubmitted: (val) {
                  setState(() {
                    _r = int.tryParse(val);
                  });
                },
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _result = _controller.text; // ناخد النص المكتوب
                    _r = int.tryParse(_c.text); // ناخد النص المكتوب
                  });
                },
                child: Text("اعرض النص"),
              ),
              SizedBox(height: 20),
              Text("  name : $_result"),
              Text("  number : $_r"),
            ],
          ),
        ),
      ),
    );
  }
}
