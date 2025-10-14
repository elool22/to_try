import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:totry/Componant/TextFormField2.dart';

class AddNote extends StatefulWidget {
  final String docid; // id الخاص بالـ category اللي هندخل جواها note
  const AddNote({super.key, required this.docid});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final GlobalKey<FormState> formState = GlobalKey<FormState>();
  final TextEditingController note = TextEditingController();
  bool isLoading = false;

  Future<void> addNote() async {
    if (!formState.currentState!.validate()) return;

    try {
      setState(() => isLoading = true);

      // تحديد المسار: categories → docid → notes (subcollection)
      CollectionReference notesRef = FirebaseFirestore.instance
          .collection('categories')
          .doc(widget.docid)
          .collection('notes');

      await notesRef.add({
        'note': note.text.trim(),
        'userId': FirebaseAuth.instance.currentUser!.uid,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // بعد الإضافة نرجع للصفحة الرئيسية
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil("homepage", (route) => false);
    } catch (e) {
      print("Error adding note: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to add note')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Note")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: formState,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CustomTextFormAdd(
                      hinttext: "Enter note",
                      mycontroller: note,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter a note";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    MaterialButton(
                      color: Colors.grey,
                      onPressed: addNote,
                      child: const Text("Add"),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
