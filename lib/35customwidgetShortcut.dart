import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// الأبلكيشن الأساسي
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Custom Widget Example"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // استدعاء الـ widget اللي عملناها
              CustomButton(
                text: "Go to Home",
                color: Colors.green,
                icon: Icons.home,
                onPressed: () {
                  print("انت دخلت على الهوم ✅");
                },
              ),

              SizedBox(height: 20),

              CustomButton(
                text: "Add to Favorites",
                color: Colors.red,
                icon: Icons.favorite,
                onPressed: () {
                  print("ضفت حاجة للمفضلة ❤️");
                },
              ),

              SizedBox(height: 20),

              CustomButton(
                text: "Settings",
                color: Colors.orange,
                icon: Icons.settings,
                onPressed: () {
                  print("فتحت الإعدادات ⚙️");
                },
              ),
              SizedBox(height: 20),

              CustomButton(
                text: "Mail",
                color: Colors.blueAccent,
                icon: Icons.mail,
                onPressed: () {
                  print("Mail❤️");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// الـ Custom Widget اللي عملناها
class CustomButton extends StatelessWidget {
  final String text; // النص اللي هيظهر
  final Color color; // لون الزرار
  final IconData icon; // الأيقونة اللي جوه الزرار
  final VoidCallback onPressed; // الحدث اللي هيحصل لما تدوس

  // constructor بياخد القيم دي
  CustomButton({
    required this.text,
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color, // اللون اللي جاي من برة
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 25),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: onPressed, // الفنكشن اللي جاي من برة
      icon: Icon(icon, color: Colors.white),
      label: Text(text, style: TextStyle(fontSize: 18, color: Colors.white)),
    );
  }
}
