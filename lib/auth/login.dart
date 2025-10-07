import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:totry/Componant/TextFormField.dart';
import 'package:totry/Componant/CustomerLogo.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController Email = TextEditingController();
  TextEditingController Password = TextEditingController();

  GlobalKey<FormState> formState = GlobalKey<FormState>();
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future signInWithGoogle() async {
    // Sign out first to force account selection
    await _googleSignIn.signOut();

    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    if (googleUser == null) {
      // User canceled the sign-in
      throw Exception("Google sign-in cancelled");
    }

    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Sign in with Firebase
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Form(
              key: formState,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Customerlogo(),
                  SizedBox(height: 20),
                  Text(
                    "Login",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  Text(
                    "Login To Continue Using The App",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Email",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  CustomTextForm(
                    hinttext: "Enter your Email",
                    mycontroller: Email,
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Password",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  CustomTextForm(
                    hinttext: "Enter Your Password",
                    mycontroller: Password,
                  ),
                  SizedBox(height: 6),
                  InkWell(
                    onTap: () async {
                      if (Email.text == "") {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'Error',
                          desc: 'write your mail',
                        ).show();
                        return;
                      }

                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(
                          email: Email.text,
                        );
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.success,
                        animType: AnimType.rightSlide,
                        title: 'Change Password',
                        desc: 'Re-password link is done',
                      ).show();
                      } catch (e) {
                        AwesomeDialog(
                        context: context,
                        dialogType: DialogType.error,
                        animType: AnimType.rightSlide,
                        title: 'Change Password',
                        desc: 'Your mail is not exist',
                      ).show();
                      }

                    },
                    child: Container(
                      alignment: Alignment.topRight,
                      child: const Text("forget Password?"),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            MaterialButton(
              height: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              color: Colors.cyan,
              onPressed: () async {
                try {
                  final credential = await FirebaseAuth.instance
                      .signInWithEmailAndPassword(
                        password: Password.text,
                        email: Email.text,
                      );
                  if (credential.user!.emailVerified) {
                    Navigator.of(context).pushReplacementNamed("homepage");
                  } else {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      animType: AnimType.rightSlide,
                      title: 'Email Not Verified',
                      desc:
                          'Please check your inbox to verify your email. You can resend the verification link.',
                      btnCancelOnPress: () {},
                      btnOkText: "Resend Email",
                      btnOkOnPress: () {
                        credential.user!.sendEmailVerification();
                      },
                    ).show();
                  }
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'user-not-found') {
                    print('No user found for that email.');
                  } else if (e.code == 'wrong-password') {
                    print('Wrong password provided for that user.');
                  }
                }
              },
              child: const Text("Login"),
            ),
            SizedBox(height: 20),
            MaterialButton(
              height: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              color: Colors.cyan,
              onPressed: () async {
                try {
                  final userCredential = await signInWithGoogle();
                  print("✅ Signed in: ${userCredential.user?.displayName}");
                  Navigator.of(context).pushReplacementNamed("homepage");
                } catch (e) {
                  print("❌ Google sign-in error: $e");
                }
              },
              child: const Text("Sign with Google"),
            ),
            SizedBox(height: 20),
            Center(child: Text("..............or...............")),
            SizedBox(height: 100),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.facebook),
                  iconSize: 50,
                  color: Colors.blue,
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.apple),
                  iconSize: 50,
                  color: Colors.black,
                ),
              ],
            ),
            SizedBox(height: 60),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("SignUp");
              },
              child: Center(
                child: Row(
                  children: [
                    Text("Don't Have an account ?"),
                    Text(
                      "  SignUp",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
