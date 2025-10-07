import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    // مهم جدًا نمسح الكنترولرز لما الواجهة تتقفل عشان مانعملش memory leak
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("TextFormField with autovalidate"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            // هنا بقى الميزة: autovalidateMode
            // بيخليك تحدد امتى الفالديشن يشتغل
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: "Name",
                    hintText: "اكتب اسمك...",
                    prefixIcon: Icon(Icons.person, color: Colors.blue),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "الاسم مطلوب";
                    }
                    if (value.length < 3) {
                      return "الاسم لازم يكون أكتر من 3 حروف";
                    }
                    return null; // يعني مفيش مشكلة
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "اكتب الإيميل...",
                    prefixIcon: Icon(Icons.email, color: Colors.green),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "الإيميل مطلوب";
                    }
                    if (!value.contains("@")) {
                      return "الإيميل لازم يحتوي على @";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // لسه ممكن أعمل check يدوي هنا
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("تمام يا معلم ✅")));
                    }
                  },
                  child: Text("سجّل"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
