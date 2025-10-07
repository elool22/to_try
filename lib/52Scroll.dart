import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scroll & Animation Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ScrollExample(),
    );
  }
}

class ScrollExample extends StatefulWidget {
  @override
  _ScrollExampleState createState() => _ScrollExampleState();
}

class _ScrollExampleState extends State<ScrollExample> {
  // 📌 هنا بنعرف الـ ScrollController
  // الـ ScrollController هو اللي بيدينا القدرة إننا نتحكم في الـ ListView
  // زي نعرف مكانه الحالي، أو نعمل له scroll لمكان معين، أو نعمل انيميشن للنقل.
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // 📌 هنا في initState بنقدر نجهز أي حاجة مرتبطة بالـ ScrollController
    // زي إننا نسمع (listen) لحركة السكرول ونطبعها أو نستخدمها.
    _scrollController.addListener(() {
      print("Current scroll offset: ${_scrollController.offset}");
    });
  }

  @override
  void dispose() {
    // 📌 هنا في dispose لازم نعمل clean up للـ ScrollController
    // علشان نتجنب أي memory leaks (تسريب للذاكرة).
    _scrollController.dispose();
    super.dispose();
  }

  // 📌 فانكشن بتنقلنا لفوق بأنيماشن سلس
  void _scrollToTop() {
    _scrollController.animateTo(
      0, // المكان صفر يعني فوق
      duration: Duration(seconds: 1), // وقت الأنيميشن
      curve: Curves.easeInOut, // نوع الحركة
    );
  }

  // 📌 فانكشن بتنقلنا لتحت بأنيماشن سلس
  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent, // أقصى مكان تحت
      duration: Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Scroll with Animation Example")),
      body: Column(
        children: [
          Expanded(
            // 📌 هنا عملنا ListView.builder
            // ليه builder؟ لأنه أفضل لما يكون عدد العناصر كبير، بيبني اللي محتاجه بس.
            child: ListView.builder(
              controller: _scrollController, // ربطناه بالـ ScrollController
              itemCount: 100, // عدد العناصر كبير (100 عنصر)
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text("Item ${index + 1}"),
                );
              },
            ),
          ),
          // 📌 أزرار التحكم
          // زرار ينقلنا لفوق + زرار ينقلنا لتحت
          Container(
            color: Colors.grey.shade200,
            padding: EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton.icon(
                  onPressed: _scrollToTop,
                  icon: Icon(Icons.arrow_upward),
                  label: Text("Scroll to Top"),
                ),
                ElevatedButton.icon(
                  onPressed: _scrollToBottom,
                  icon: Icon(Icons.arrow_downward),
                  label: Text("Scroll to Bottom"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
