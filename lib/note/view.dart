import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:totry/note/add.dart';

class NoteView extends StatefulWidget {
  final String categoryId; // ✅ لازم تضيف الباراميتر ده

  const NoteView({super.key, required this.categoryId, required String docid}); // ✅ required هنا

  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {
  bool isLoading = true;
  TextEditingController noteController = TextEditingController();
  List <QueryDocumentSnapshot>data = [];

  getData() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("categories")
        .doc(widget.categoryId)
        .collection("note")
        .get();

    print("Number of notes: ${querySnapshot.docs.length}");
    for (var doc in querySnapshot.docs) {
      print("Note: ${doc['note']}");
    }

    data.clear();
    data.addAll(querySnapshot.docs);
    isLoading = false;
    setState(() {});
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
        onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(
            builder:( context )=> AddNote(docid: widget.categoryId)
          ));
        },

        child: const Icon(Icons.add),),
      appBar: AppBar(title: const Text("Notes"),
      actions:[
        IconButton(
        onPressed: ()async{
          GoogleSignIn googleSignIn = GoogleSignIn();
          googleSignIn.disconnect();
          await FirebaseAuth.instance.signOut();
          Navigator.of(context).pushNamedAndRemoveUntil("Login", (Route)=>false);
        },
        icon: Icon(Icons.exit_to_app))]),
        body:isLoading ==true
        ?Center(
          child: CircularProgressIndicator(),
        )
        :GridView.builder(itemCount: data.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisExtent: 160),
                itemBuilder: (context,i){
                  return InkWell(
                    onLongPress: (){
                      AwesomeDialog(context: context,
                      dialogType: DialogType.warning,
                      animType: AnimType.rightSlide,
                      title: 'Error',
                      desc: 'choose',
                      btnCancelText: 'Delete',
                      btnOkText: 'Edit',
                      )..show();
                    },
                    child: Card(
                      child: Container(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Text("${data[i]['note']}"),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }
        }
