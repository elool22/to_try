import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// الواجهة الرئيسية للتطبيق
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // نخفي الشريط اللي فوق
      home: SwitchExampleScreen(), // صفحة السويتشات
    );
  }
}

// StatefulWidget لإن القيم هتتغير (On/Off)
class SwitchExampleScreen extends StatefulWidget {
  @override
  _SwitchExampleScreenState createState() => _SwitchExampleScreenState();
}

class _SwitchExampleScreenState extends State<SwitchExampleScreen> {
  // الحالات (State) اللي هنتحكم فيها
  bool _wifiEnabled = false;
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("مثال على Switch و SwitchListTile")),
      body: ListView(
        children: [
          // 🔹 مثال على Switch العادي (مع Row)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("تشغيل البلوتوث", style: TextStyle(fontSize: 18)),
                Switch(
                  activeColor: Colors.green,
                  inactiveThumbColor: Colors.black,
                  inactiveTrackColor: Colors.black54,

                  value: _wifiEnabled,
                  onChanged: (newValue) {
                    setState(() {
                      _wifiEnabled = newValue; // نغيّر القيمة
                    });
                  },
                ),
              ],
            ),
          ),

          Divider(), // خط فاصل للوضوح
          // 🔹 مثال على SwitchListTile (الأكثر استخداماً)
          SwitchListTile(
            // الفرق ان دي بتاخد العرض كامل يعني ممكن تضغط في اي حته في السطر عادي
            title: Text("تفعيل الإشعارات"),
            subtitle: Text("استقبال إشعارات التطبيق فورياً"),
            secondary: Icon(Icons.notifications_active, color: Colors.blue),
            value: _notificationsEnabled,
            onChanged: (newValue) {
              setState(() {
                _notificationsEnabled = newValue;
              });
            },
          ),

          Divider(),

          // 🔹 عرض النتايج (UI Feedback)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "🔧 الإعدادات الحالية:\n"
              "- البلوتوث: ${_wifiEnabled ? "تشغيل" : "إيقاف"}\n"
              "- الإشعارات: ${_notificationsEnabled ? "تشغيل" : "إيقاف"}",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
/* ده اللي عملته بإيدي
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _notifications = true;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('My App')),
        body: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                Switch(
                  activeThumbColor: Colors.greenAccent,
                  inactiveThumbColor: Colors.red,
                  inactiveTrackColor: Colors.black54,
                  value: _notifications,
                  onChanged: (val) {
                    setState(() {
                      _notifications = val;
                    });
                  },
                ),
              ],
            ),

                      ),
                    ),
                  );

              }
            }

 */
