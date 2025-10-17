import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '69homepage.dart';
import 'dart:io';

class UserFilterPage extends StatefulWidget {
  const UserFilterPage({super.key});

  @override
  State<UserFilterPage> createState() => _UserFilterPageState();
}

class _UserFilterPageState extends State<UserFilterPage> {
  File? file;
  getImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? photoCamera = await picker.pickImage(
        source: ImageSource.camera,
      );

      if (photoCamera == null) {
        // المستخدم لغى العملية
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("لم يتم التقاط أي صورة")));
        return;
      }

      setState(() {
        file = File(photoCamera.path);
      });
    } catch (e) {
      debugPrint("Error while picking image: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("حدث خطأ أثناء فتح الكاميرا: $e")));
    }
  }


  Future<void> incrementPhone(String docId) async {
    DocumentReference documentReference = FirebaseFirestore.instance
        .collection('users')
        .doc(docId);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot snapshot = await transaction.get(documentReference);
      if (snapshot.exists) {
        var data = snapshot.data() as Map<String, dynamic>;
        int phone = (data['phone'] ?? 0) + 100;
        transaction.update(documentReference, {"phone": phone});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    CollectionReference users = FirebaseFirestore.instance.collection('users');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Realtime Users"),
        backgroundColor: Colors.teal,
      ),

      // ✅ زرارين FloatingActionButton في Row
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // زرار الإضافة
          FloatingActionButton(
            heroTag: "addBtn",
            backgroundColor: Colors.red,
            child: const Icon(Icons.add, color: Colors.white),
            onPressed: () async {
              WriteBatch batch = FirebaseFirestore.instance.batch();

              // استخدم IDs ثابتة لتجنب التكرار
              DocumentReference doc1 = users.doc('memo');
              DocumentReference doc2 = users.doc('manosh');

              batch.set(doc1, {"name": "Memo", "age": 18, "phone": 175});
              batch.set(doc2, {"name": "Manosh", "age": 19, "phone": 625});

              await batch.commit();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Users added/updated successfully!'),
                ),
              );
            },
          ),

          const SizedBox(width: 15),

          // زرار الرجوع للهوم
          FloatingActionButton(
            heroTag: "homeBtn",
            backgroundColor: Colors.blue,
            child: const Icon(Icons.home, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            },
          ),
        ],
      ),

      // ✅ StreamBuilder للعرض اللحظي
      body: Column(
        children: [
          MaterialButton(
            onPressed: ()async {
             await getImage();
                 },
                 child: Text("take photo with Camera"),
          ),
          if(file != null) Image.file(file!,width: 100,height: 100,fit: BoxFit.fill),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: users.orderBy("age", descending: true).snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No users found"));
                }

                final data = snapshot.data!.docs;

                return ListView.builder(
                  padding: const EdgeInsets.all(12.0),
                  itemCount: data.length,
                  itemBuilder: (context, i) {
                    final user = data[i];
                    return Center(
                      child: InkWell(
                        onTap: () async {
                          await incrementPhone(user.id);
                        },
                        child: ListTile(
                          title: Text(
                            user['name'] ?? 'No Name',
                            style: const TextStyle(
                              fontSize: 21,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text("age: ${user['age'] ?? 'Unknown'}"),
                          trailing: Text(
                            "${user['phone'] ?? 0}\$",
                            style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
