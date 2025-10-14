import 'package:flutter/material.dart';

class CustomTextFormAdd extends StatelessWidget {
  final String hinttext;
  final TextEditingController mycontroller;
  final String? Function(String?)? validator; // ✅ عشان نقدر نتحقق من القيم
  final int maxLines; // ✅ للسماح بعدة أسطر لو محتاج

  const CustomTextFormAdd({
    super.key,
    required this.hinttext,
    required this.mycontroller,
    this.validator, // ✅ اختيارية
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: mycontroller,
      validator: validator, // ✅ هنا بيتم استخدام الفاليديتور
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hinttext,
        hintStyle: const TextStyle(
          fontWeight: FontWeight.w300,
          color: Colors.grey,
          fontSize: 15,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
        filled: true,
        fillColor: Colors.grey[300],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(60),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(60),
          borderSide: const BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
