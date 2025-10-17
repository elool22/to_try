import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:totry/Componant/TextFormField2.dart';

class EditNote extends StatefulWidget {
  final String notedocid;
  final String value;
  final String categorydocid;

  const EditNote({
    super.key,
    required this.notedocid,
    required this.categorydocid,
    required this.value,
  });

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  final GlobalKey<FormState> formState = GlobalKey<FormState>();
  final TextEditingController note = TextEditingController();
  bool isLoading = false;

  // ✅ دي الميثود الصح للتعديل
  Future<void> editNote() async {
    if (!formState.currentState!.validate()) return;

    try {
      setState(() => isLoading = true);

      // تحديد المسار الصحيح: categories → categorydocid → note → notedocid
      CollectionReference notesRef = FirebaseFirestore.instance
          .collection('categories')
          .doc(widget.categorydocid)
          .collection('note');

      await notesRef.doc(widget.notedocid).update({
        'note': note.text.trim(),
        'userId': FirebaseAuth.instance.currentUser!.uid,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      Navigator.of(context).pop();
    } catch (e) {
      print("Error editing note: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to edit note')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    note.text = widget.value;
  }

  @override
  void dispose() {
    note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Note")),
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
                      onPressed: editNote, // ✅ هنا نادينا الصح
                      child: const Text("Save Changes"),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
