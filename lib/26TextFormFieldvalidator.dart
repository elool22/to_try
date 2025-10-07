import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: FormExample());
  }
}

class FormExample extends StatefulWidget {
  @override
  State<FormExample> createState() => _FormExampleState();
}

class _FormExampleState extends State<FormExample> {
  // مفتاح الفورم (عشان نتحكم فيه ونعمل validate)
  final _formKey = GlobalKey<FormState>();

  // Controllers عشان نمسك القيم المكتوبة
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    // نفضي الـ controllers عشان مايحصلش memory leak
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Form & Validator Example"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey, // هنا ربطنا الفورم بالمفتاح
          child: Column(
            children: [
              // TextFormField الأول (الاسم)
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "اسمك",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "❌ لازم تكتب اسمك";
                  } else if (value.length < 3) {
                    return "❌ الاسم لازم يكون 3 حروف على الأقل";
                  }
                  return null; // ✅ المدخل صحيح
                },
              ),
              SizedBox(height: 20),

              // TextFormField التاني (الرقم)
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "رقم التليفون",
                  prefixIcon: Icon(Icons.call),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "❌ لازم تكتب رقم التليفون";
                  } else if (value.length != 11) {
                    return "❌ الرقم لازم يكون 11 رقم بالظبط";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  // هنا بيتحقق من كل الـ validator في الفورم
 /*اهم سطر تقريبا*/ if (_formKey.currentState!.validate()) {
                    // لو كله تمام
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("✅ البيانات صحيحة!")),
                    );
                  }
                },
                child: Text("تحقق من البيانات"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
