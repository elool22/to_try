import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // هنولّد List من 20 عنصر باستخدام List.generate
  final List<String> items = List.generate(
    20,
    (index) => "Product ${index + 1}",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List.generate Example")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text("${index + 1}")),
              title: Text(items[index]),
              subtitle: Text("Description for ${items[index]}"),
            ),
          );
        },
      ),
    );
  }
}
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: GridExample());
//   }
// }

// class GridExample extends StatelessWidget {
//   GridExample({super.key});

//   // توليد 12 منتج (Product 1 ... Product 12)
//   final List<String> products = List.generate(
//     12,
//     (index) => "Product ${index + 1}",
//   );

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("List.generate"),
//         backgroundColor: Colors.blueAccent
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: GridView.count(
//           crossAxisCount: 2, // عدد الأعمدة
//           crossAxisSpacing: 10,
//           mainAxisSpacing: 10,
//           children: List.generate(products.length, (index) {
//             return Card(
//               elevation: 10,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.shopping_bag, size: 40, color: Colors.blueAccent),
//                   SizedBox(height: 10),
//                   Text(
//                     products[index],
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 15),
//                   Text("\$${(index + 1) * 10}"),
//                 ],
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
