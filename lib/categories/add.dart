import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:totry/Componant/TextFormField2.dart';


class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  CollectionReference categories = FirebaseFirestore.instance.collection(
    'categories',
  );

  Future<void> addUser() {
    // Call the user's CollectionReference to add a new user
    return categories
        .add({
          'name': name.text,
          "id":FirebaseAuth.instance.currentUser!.uid
          // John Doe

        })

        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Page")),
      body: Form(
        key: formState,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
              child: CustomTextFormAdd(
                hinttext: "Enter Name",
                mycontroller: name,
              ),
            ),
            MaterialButton(
              onPressed: () async {
                final newName = name.text.trim();
                if (newName.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a name')),
                  );
                  return;
                }

                DocumentReference docRef = await categories.add({
                  'name': newName,
                  'id': FirebaseAuth.instance.currentUser!.uid,
                });

                print("Category Added with ID: ${docRef.id}");

                Navigator.of(context).pop();
              },

              child: Text("Add"),
              color: Colors.grey,
            ),

          ],
        ),
      ),
    );
  }
}
