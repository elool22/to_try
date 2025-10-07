import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async{
   WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> getCurrentLocationApp() async {
    bool serviceEnabled;
    LocationPermission permission;

    // نتأكد إن خدمة الـ GPS شغالة
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print("خدمة تحديد الموقع غير مفعلة!");
      return;
    }

    // نتحقق من الصلاحية
    permission = await Geolocator.checkPermission();
    print("Permission now: $permission");

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      print("Permission Denied!");
      return;
    }

    if (permission == LocationPermission.deniedForever) {
      print("Permission Denied Forever! افتح الإعدادات.");
      return;
    }


    // هنا في حالة السماح (whileInUse أو always)
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    print("=============");
    print("Lat: ${position.latitude}, Lng: ${position.longitude}");
    print("=============");
  }

  @override
  void initState() {
    super.initState();
    getCurrentLocationApp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Geolocator"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await getCurrentLocationApp();
          },
          child: const Text("Request Location"),
        ),
      ),
    );
  }
}
