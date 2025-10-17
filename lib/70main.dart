import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:totry/auth/login.dart';
import 'package:totry/auth/SignUp.dart';
import '69homepage.dart';
import 'categories/add.dart';
import 'note/view.dart';
import '71Filter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // بدون options

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('==== User is currently signed out!');
      } else {
        print('==== User is signed in!');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.tealAccent,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: UserFilterPage(),
      //     (FirebaseAuth.instance.currentUser != null &&
      //         FirebaseAuth.instance.currentUser!.emailVerified)
      //     ? HomePage()
      //     : Login(),
      routes: {
        "Login": (context) => Login(),
        "SignUp": (context) => SignUp(),
        "homepage": (context) => HomePage(),
        "addcategory": (context) => AddCategory(),
        "filter":(comtext)=> UserFilterPage(),
      },
    );
  }
}
