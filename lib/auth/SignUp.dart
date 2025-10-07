import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:totry/Componant/TextFormField.dart';
import 'package:totry/Componant/CustomerLogo.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController Username = TextEditingController();
  TextEditingController Email = TextEditingController();
  TextEditingController Password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Customerlogo(),
                Container(height: 20),

                Text(
                  "SignUp",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                ),

                Text(
                  "SignUp To Continue Using The App",
                  style: TextStyle(color: Colors.grey),
                ),

                Container(height: 20),

                Container(height: 10),

                Text(
                  "Username",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Container(height: 10),
                CustomTextForm(
                  hinttext: "Enter your Username",
                  mycontroller: Username,
                ),
                Container(height: 10),
                Text(
                  "Email",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Container(height: 10),
                CustomTextForm(
                  hinttext: "Enter your Email",
                  mycontroller: Email,
                ),
                Container(height: 15),
                const Text(
                  "Password",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Container(height: 10),
                CustomTextForm(
                  hinttext: "Enter Your Password",
                  mycontroller: Password,
                ),
                Container(height: 6),
              ],
            ),
            Container(height: 100),
            MaterialButton(
              height: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              color: Colors.cyan,
              onPressed: () async {
                try {
                  final credential = await FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                        email: Email.text,
                        password: Password.text,
                      );

                  // ✅ السطر اللي بيبعت لينك التحقق
                  await FirebaseAuth.instance.currentUser
                      ?.sendEmailVerification();

                  print("=== Email verification sent ===");


                  // ✅ رسالة تأكيد للمستخدم
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "تم إرسال رابط التحقق إلى بريدك الإلكتروني ✅",
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );

                  Navigator.of(context).pushReplacementNamed('Login');
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'weak-password') {
                    print('The password provided is too weak.');
                  } else if (e.code == 'email-already-in-use') {
                    print('The account already exists for that email.');
                  }
                } catch (e) {
                  print(e);
                }
              },
              child: const Text("SignUp"),
            ),

            Container(height: 90),
            InkWell(
              onTap: () {
                Navigator.of(context).pushNamed("Login");
              },
              child: Center(
                child: Row(
                  children: [
                    Text("Have an account ?"),
                    Text(
                      " Login",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
