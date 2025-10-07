import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ده الـ Widget الرئيسي بتاعنا
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // نخفي الشريط اللي فوق
      home: CounterScreen(), // هنروح لصفحة العداد
    );
  }
}

// هنا بنعمل StatefulWidget لإننا عارفين إن فيه حاجة هتتغير
class CounterScreen extends StatefulWidget {
  @override
  _CounterScreenState createState() {
    return _CounterScreenState();
  }
}

// ده الـ State اللي هيحتفظ بالبيانات المتغيرة
class _CounterScreenState extends State<CounterScreen> {
  int _i = 0; // قيمة العداد (بتبدأ من صفر)

  // دالة بتزوّد العداد +1
  void _increment() {
    setState(() {
      _i++; // نزود قيمة العداد
    });
  }

  // دالة بتقلل العداد -1
  void _decrement() {
    setState(() {
      _i--; // نقلل قيمة العداد
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("عداد بسيط"),
      backgroundColor: Colors.greenAccent),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // نخلي العناصر في النص
          children: [
            Text("القيمة الحالية:", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.deepPurpleAccent)),
            Text(
              '$_i', // نعرض قيمة العداد هنا
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(

                  onPressed: _increment, // لما تدوس يزوّد
                  child: Text("زيادة",style: TextStyle(color: Colors.teal),) ,

                ),
                SizedBox(width: 20), // مسافة بين الزرارين
                ElevatedButton(

                  onPressed: _decrement, // لما تدوس يقلل
                  child: Text("نقصان"),


                  //الزرار
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    foregroundColor: const Color.fromARGB(255, 57, 209, 220),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20 , vertical: 10
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: Colors.grey
                      ),
                    ),
                    elevation: 10,

                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
