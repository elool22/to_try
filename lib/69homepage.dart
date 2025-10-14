import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:totry/categories/edit.dart';
import 'package:totry/note/view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {
          Navigator.of(context).pushNamed("addcategory");
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("Firebase"),
        actions: [
          IconButton(
            onPressed: () async {
              GoogleSignIn googleSignIn = GoogleSignIn();
              googleSignIn.disconnect();
              await FirebaseAuth.instance.signOut();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil("Login", (route) => false);
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: Column(
        children: [
          if (FirebaseAuth.instance.currentUser != null &&
              !FirebaseAuth.instance.currentUser!.emailVerified)
            MaterialButton(
              color: Colors.teal,
              onPressed: () {
                FirebaseAuth.instance.currentUser!.sendEmailVerification();
              },
              child: Text("Please verify Your Email!"),
            ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection("categories")
                  .where(
                    "id",
                    isEqualTo: FirebaseAuth.instance.currentUser!.uid,
                  )
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text("Error loading data"));
                }

                if (!snapshot.hasData) {
                  // شكل تحميل أنيق
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 60,
                          width: 60,
                          child: CircularProgressIndicator(
                            strokeWidth: 6,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.teal,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Loading categories...",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                var data = snapshot.data!.docs;

                return GridView.builder(
                  itemCount: data.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 160,
                  ),
                  itemBuilder: (context, i) {
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                NoteView(docid: data[i].id, categoryId: '',),
                          ),
                        );
                      },
                      onLongPress: () {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.warning,
                          animType: AnimType.rightSlide,
                          title: "Choose action",
                          desc: "Edit or delete this category",
                          btnOkText: "Edit",
                          btnCancelText: "Delete",
                          btnOkOnPress: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => Edit(
                                  docid: data[i].id,
                                  oldname: data[i]['name'],
                                ),
                              ),
                            );
                          },
                          btnCancelOnPress: () async {
                            await FirebaseFirestore.instance
                                .collection("categories")
                                .doc(data[i].id)
                                .delete();
                            // لا حاجة لعمل pushReplacement هنا لأن الـ StreamBuilder هيلاحظ الحذف أوتوماتيكيا
                          },
                        ).show();
                      },
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Image.network(
                                "https://t3.ftcdn.net/jpg/15/58/52/34/360_F_1558523470_7tWyKiK2iMSisyK2ia5OUzUspS2z9AIO.jpg",
                                height: 100,
                                fit: BoxFit.fill,
                              ),
                              const SizedBox(height: 8),
                              Text("${data[i]['name']}"),
                            ],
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
