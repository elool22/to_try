import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:totry/71Filter.dart';
import 'package:totry/note/add.dart';
import 'package:totry/note/edit.dart'; // ✅ غيرنا اسم الملف ليبقى طبيعي وواضح

class NoteView extends StatefulWidget {
  final String docid; // id الخاص بالـ category

  const NoteView({super.key, required this.docid});

  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {
  bool isLoading = true;
  List<QueryDocumentSnapshot> data = [];

  Future<void> getData() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("categories")
          .doc(widget.docid)
          .collection("note")
          .get();

      print("Number of notes: ${querySnapshot.docs.length}");
      data = querySnapshot.docs;
    } catch (e) {
      print("Error fetching notes: $e");
      data = [];
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {
          Navigator.of(context)
              .push(
                MaterialPageRoute(
                  builder: (context) => AddNote(docid: widget.docid),
                ),
              )
              .then((_) {
                setState(() {
                  isLoading = true;
                });
                getData();
              });
        },
        child: const Icon(Icons.add),
      ),

      // ✅ AppBar بعد التعديل (بدون تكرار)
      appBar: AppBar(
        title: const Text("Notes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const UserFilterPage()),
              );
            },
          ),
          IconButton(
            onPressed: () async {
              GoogleSignIn googleSignIn = GoogleSignIn();
              await googleSignIn.disconnect();
              await FirebaseAuth.instance.signOut();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil("Login", (route) => false);
            },
            icon: const Icon(Icons.exit_to_app),
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : data.isEmpty
          ? const Center(child: Text("No notes yet"))
          : GridView.builder(
              itemCount: data.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 160,
              ),
              itemBuilder: (context, i) {
                return InkWell(
                  onLongPress: () {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      animType: AnimType.rightSlide,
                      title: "Delete note",
                      desc: "Are you sure you want to delete this note?",
                      btnCancelText: "Cancel",
                      btnCancelOnPress: () {},
                      btnOkText: "Delete",
                      btnOkColor: Colors.red,
                      btnOkOnPress: () async {
                        await FirebaseFirestore.instance
                            .collection("categories")
                            .doc(widget.docid)
                            .collection("note")
                            .doc(data[i].id)
                            .delete();

                        await getData();
                      },
                    ).show();
                  },
                  onTap: () {
                    Navigator.of(context)
                        .push(
                          MaterialPageRoute(
                            builder: (context) => EditNote(
                              notedocid: data[i].id,
                              categorydocid: widget.docid,
                              value: data[i]['note'],
                            ),
                          ),
                        )
                        .then((_) {
                          setState(() {
                            isLoading = true;
                          });
                          getData();
                        });
                  },
                  child: Card(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [Text("${data[i]['note'] ?? ''}")],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
