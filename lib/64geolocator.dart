import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';

void main() {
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
  getCurrentLocationApp() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (serviceEnabled == false) {
      return;
    }

    permission = await Geolocator.checkPermission();
    print("Permission now: $permission");

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      print("Denaid");
    }
    if (permission == LocationPermission.whileInUse) {
      Position position = await Geolocator.getCurrentPosition();
      print("=============");
      print(position.latitude);
      print(position.longitude);
      print("=============");
    }
  }

  @override
  void initState() {
    super.initState();
    getCurrentLocationApp();
  }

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
          child: Text("Request Location"),
        ),
      ),
    );
  }
}


// // بتاع شات
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: GeoLocatorExample(),
//     );
//   }
// }

// class GeoLocatorExample extends StatefulWidget {
//   const GeoLocatorExample({super.key});

//   @override
//   State<GeoLocatorExample> createState() => _GeoLocatorExampleState();
// }

// class _GeoLocatorExampleState extends State<GeoLocatorExample> {
//   String location = "لم يتم الحصول على الموقع بعد";

//   // دالة لفحص الصلاحيات
//   Future<bool> _handlePermission() async {
//     LocationPermission permission;

//     // نفحص لو GPS مش متفعل
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       setState(() {
//         location = "خدمة تحديد الموقع غير مفعلة!";
//       });
//       return false;
//     }

//     // نطلب الصلاحية
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         setState(() {
//           location = "تم رفض صلاحية الموقع!";
//         });
//         return false;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       setState(() {
//         location = "الصلاحية مرفوضة للأبد (لازم من الإعدادات)";
//       });
//       return false;
//     }

//     return true;
//   }

//   // دالة للحصول على الموقع الحالي
//   Future<void> _getCurrentLocation() async {
//     if (!await _handlePermission()) return;

//     Position pos = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     setState(() {
//       location =
//           "الموقع الحالي:\n"
//           "Lat: ${pos.latitude}, Lng: ${pos.longitude}";
//     });
//   }

//   // دالة للحصول على الموقع باستمرار (stream)
//   void _getLocationStream() async {
//     if (!await _handlePermission()) return;

//     Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(
//         accuracy: LocationAccuracy.high,
//         distanceFilter: 10, // التحديث كل 10 متر
//       ),
//     ).listen((Position pos) {
//       setState(() {
//         location =
//             "تحديث مستمر:\n"
//             "Lat: ${pos.latitude}, Lng: ${pos.longitude}";
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Geolocator Example"),
//         backgroundColor: Colors.teal,
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 location,
//                 style: const TextStyle(fontSize: 18),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _getCurrentLocation,
//                 child: const Text("Get Current Location"),
//               ),
//               const SizedBox(height: 10),
//               ElevatedButton(
//                 onPressed: _getLocationStream,
//                 child: const Text("Start Location Stream"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


























// بتاع شات برضو
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   Timer? _timer;

//   @override
//   void initState() {
//     super.initState();
//     _checkPermissionAndStart();
//   }

//   Future<void> _checkPermissionAndStart() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       print("❌ Location services are disabled.");
//       return;
//     }

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         print("❌ Location permissions are denied.");
//         return;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       print("❌ Location permissions are permanently denied.");
//       return;
//     }

//     // يطبع الموقع كل 5 ثواني
//     _timer = Timer.periodic(const Duration(seconds: 5), (timer) async {
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       print("📍 Lat: ${position.latitude}, Lng: ${position.longitude}");
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: Scaffold(body: Center(child: Text("Location Test Running..."))),
//     );
//   }
// }
