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
    await _googleSignIn.signOut(); // لضمان اختيار الحساب من الأول
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    if (googleUser == null) {
      throw Exception("Google sign-in cancelled");
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  // 🔥 دالة بسيطة لعرض Dialog تحميل أنيق
  void showLoadingDialog(
    BuildContext context, {
    String message = "Loading...",
  }) {
    showDialog(
      context: context,
      barrierDismissible: false, // المستخدم ما يقفلهاش بإيده
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.black.withOpacity(0.7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(
                  color: Colors.cyan,
                  strokeWidth: 5,
                ),
                const SizedBox(height: 20),
                Text(
                  message,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 🔥 دالة لغلق الـ Dialog بعد التحميل
  void hideLoadingDialog(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            Form(
              key: formState,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Customerlogo(),
                  const SizedBox(height: 20),
                  const Text(
                    "Login",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  const Text(
                    "Login To Continue Using The App",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Email",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  CustomTextForm(
                    hinttext: "Enter your Email",
                    mycontroller: Email,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Password",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  CustomTextForm(
                    hinttext: "Enter Your Password",
                    mycontroller: Password,
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: () async {
                      if (Email.text == "") {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'Error',
                          desc: 'Write your email first',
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
                          desc: 'Reset password link sent to your email',
                        ).show();
                      } catch (e) {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          animType: AnimType.rightSlide,
                          title: 'Error',
                          desc: 'Email does not exist',
                        ).show();
                      }
                    },
                    child: Container(
                      alignment: Alignment.topRight,
                      child: const Text("Forget Password?"),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            MaterialButton(
              height: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              color: Colors.cyan,
              onPressed: () async {
                showLoadingDialog(context, message: "Signing in...");
                try {
                  final credential = await FirebaseAuth.instance
                      .signInWithEmailAndPassword(
                        password: Password.text,
                        email: Email.text,
                      );

                  hideLoadingDialog(context);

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
                  hideLoadingDialog(context);

                  String message = '';
                  if (e.code == 'user-not-found') {
                    message = 'No user found for that email.';
                  } else if (e.code == 'wrong-password') {
                    message = 'Wrong password provided.';
                  } else {
                    message = e.message ?? 'An unknown error occurred.';
                  }

                  AwesomeDialog(
                    context: context,
                    dialogType: DialogType.error,
                    title: 'Login Failed',
                    desc: message,
                  ).show();
                }
              },
              child: const Text(
                "Login",
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
            ),
            const SizedBox(height: 20),
            MaterialButton(
              height: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              color: Colors.cyan,
              onPressed: () async {
                showLoadingDialog(
                  context,
                  message: "Signing in with Google...",
                );
                try {
                  final userCredential = await signInWithGoogle();
                  hideLoadingDialog(context);
                  print("✅ Signed in: ${userCredential.user?.displayName}");
                  Navigator.of(context).pushReplacementNamed("homepage");
                } catch (e) {
                  hideLoadingDialog(context);
                  print("❌ Google sign-in error: $e");
                  AwesomeDialog(
                    context: context,
                    dialogType: DialogType.error,
                    title: 'Google Sign-In Failed',
                    desc: e.toString(),
                  ).show();
                }
              },
              child: const Text(
                "Sign in with Google",
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
            ),
            const SizedBox(height: 20),
            const Center(child: Text("..............or...............")),
            const SizedBox(height: 100),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.facebook),
                  iconSize: 50,
                  color: Colors.blue,
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.apple),
                  iconSize: 50,
                  color: Colors.black,
                ),
              ],
            ),
            const SizedBox(height: 60),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("SignUp");
              },
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("Don't have an account?"),
                    Text(
                      "  Sign Up",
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
