// // ده بتاع شات
// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Auth Demo',
//       theme: ThemeData.dark(),
//       home: const AuthPage(),
//     );
//   }
// }

// class AuthPage extends StatelessWidget {
//   const AuthPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // لو عايز الديفولت يكون Sign Up غيّر initialIndex إلى 1
//     return DefaultTabController(
//       length: 2,
//       initialIndex: 0, // 0 = Sign In (Default)
//       child: Scaffold(
//         backgroundColor: const Color(0xFF0F1720),
//         resizeToAvoidBottomInset: true,
//         body: SafeArea(
//           child: GestureDetector(
//             onTap: () =>
//                 FocusScope.of(context).unfocus(), // لمس برا يفصل الفوكس
//             child: Column(
//               children: [
//                 const SizedBox(height: 10),
//                 // التاب الزرارين (Sign In / Sign Up)
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 17),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color:  Colors.black87 ,
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     child: TabBar(
//                       onTap: (i) {
//                         // ممكن تضيف لوجيك هنا لو احتجت
//                       },
//                       indicator: BoxDecoration(
//                         color: const Color(0xFF22C55E),
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                       labelColor: Colors.white,
//                       indicatorWeight: 5.0,

//                       indicatorSize: TabBarIndicatorSize.tab,
//                       unselectedLabelColor: Colors.grey[400],
//                       tabs: const [
//                         Tab(text: "Sign In"),
//                         Tab(text: "Sign Up"),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 // المحتوى (TabBarView)
//                 Expanded(
//                   child: TabBarView(
//                     children: [const SignInForm(), const SignUpForm()],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// /* ------------------ Sign In ------------------ */
// class SignInForm extends StatefulWidget {
//   const SignInForm({super.key});
//   @override
//   State<SignInForm> createState() => _SignInFormState();
// }

// class _SignInFormState extends State<SignInForm> {
//   final TextEditingController emailCtrl = TextEditingController();
//   final TextEditingController passCtrl = TextEditingController();
//   final FocusNode emailFocus = FocusNode();
//   final FocusNode passFocus = FocusNode();
//   bool obscure = true;

//   @override
//   void dispose() {
//     emailCtrl.dispose();
//     passCtrl.dispose();
//     emailFocus.dispose();
//     passFocus.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: SingleChildScrollView(
//         // physics: const BouncingScrollPhysics(),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Sign in",
//               style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 24),

//             // Email
//             TextFormField(
//               controller: emailCtrl,
//               focusNode: emailFocus,
//               keyboardType: TextInputType.emailAddress,
//               textInputAction: TextInputAction.next,
//               onFieldSubmitted: (_) =>
//                   FocusScope.of(context).requestFocus(passFocus),
//               decoration: InputDecoration(
//                 labelText: "Email",
//                 labelStyle: const TextStyle(color: Colors.grey),
//                 hintText: "Enter your email",
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 14),

//             // Password
//             TextFormField(
//               controller: passCtrl,
//               focusNode: passFocus,
//               obscureText: obscure,
//               textInputAction: TextInputAction.done,
//               onFieldSubmitted: (_) => _onSignInPressed(),
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 labelStyle: const TextStyle(color: Colors.grey),
//                 hintText: "Enter your password",
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 suffixIcon: IconButton(
//                   icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
//                   onPressed: () => setState(() => obscure = !obscure),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 12),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 TextButton(
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text('Forgot password tapped')),
//                     );
//                   },
//                   child: const Text(
//                     "Forgot Password?",
//                     style: TextStyle(color: Color(0xFF22C55E)),
//                   ),
//                 ),
//                 TextButton(
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('Sign in with mobile tapped'),
//                       ),
//                     );
//                   },
//                   child: const Text(
//                     "Sign in with mobile",
//                     style: TextStyle(color: Color(0xFF22C55E)),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 18),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _onSignInPressed,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF22C55E),
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: const Text("Sign In", style: TextStyle(fontSize: 16)),
//               ),
//             ),

//             const SizedBox(height: 20),
//             const Center(
//               child: Text(
//                 "Or login with",
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ),
//             const SizedBox(height: 12),

//             // Social buttons
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 OutlinedButton.icon(
//                   onPressed: () {},
//                   icon: const Icon(Icons.facebook),
//                   label: const Text("Facebook"),
//                   style: OutlinedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: Colors.black,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 OutlinedButton.icon(
//                   onPressed: () {},
//                   icon: const Icon(Icons.g_mobiledata, size: 26),
//                   label: const Text("Google"),
//                   style: OutlinedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: Colors.black,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 22),

//             // Link to Sign Up (switch tab)
//             Center(
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Don't have an account? ",
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       DefaultTabController.of(context).animateTo(1);
//                     },
//                     child: const Text(
//                       "Sign Up",
//                       style: TextStyle(
//                         color: Color(0xFF22C55E),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }

//   void _onSignInPressed() {
//     FocusScope.of(context).unfocus();
//     final email = emailCtrl.text.trim();
//     final pass = passCtrl.text;

//     // مؤقت: نعرض Snackbar. هنا تحط اللوجيك الحقيقي (API/auth)
//     if (email.isEmpty || pass.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please fill email and password')),
//       );
//       return;
//     }

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text('Signing in with $email')));
//   }
// }

// /* ------------------ Sign Up ------------------ */
// class SignUpForm extends StatefulWidget {
//   const SignUpForm({super.key});
//   @override
//   State<SignUpForm> createState() => _SignUpFormState();
// }

// class _SignUpFormState extends State<SignUpForm> {
//   final TextEditingController nameCtrl = TextEditingController();
//   final TextEditingController emailCtrl = TextEditingController();
//   final TextEditingController passCtrl = TextEditingController();
//   final TextEditingController confirmCtrl = TextEditingController();
//   final FocusNode nameFocus = FocusNode();
//   final FocusNode emailFocus = FocusNode();
//   final FocusNode passFocus = FocusNode();
//   final FocusNode confirmFocus = FocusNode();
//   bool obscure = true;

//   @override
//   void dispose() {
//     nameCtrl.dispose();
//     emailCtrl.dispose();
//     passCtrl.dispose();
//     confirmCtrl.dispose();
//     nameFocus.dispose();
//     emailFocus.dispose();
//     passFocus.dispose();
//     confirmFocus.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Create account",
//               style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             TextFormField(
//               controller: nameCtrl,
//               focusNode: nameFocus,
//               textInputAction: TextInputAction.next,
//               onFieldSubmitted: (_) =>
//                   FocusScope.of(context).requestFocus(emailFocus),
//               decoration: InputDecoration(
//                 labelText: "Full name",
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),

//             TextFormField(
//               controller: emailCtrl,
//               focusNode: emailFocus,
//               keyboardType: TextInputType.emailAddress,
//               textInputAction: TextInputAction.next,
//               onFieldSubmitted: (_) =>
//                   FocusScope.of(context).requestFocus(passFocus),
//               decoration: InputDecoration(
//                 labelText: "Email",
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),

//             TextFormField(
//               controller: passCtrl,
//               focusNode: passFocus,
//               obscureText: obscure,
//               textInputAction: TextInputAction.next,
//               onFieldSubmitted: (_) =>
//                   FocusScope.of(context).requestFocus(confirmFocus),
//               decoration: InputDecoration(
//                 labelText: "Password",
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 suffixIcon: IconButton(
//                   icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
//                   onPressed: () => setState(() => obscure = !obscure),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),

//             TextFormField(
//               controller: confirmCtrl,
//               focusNode: confirmFocus,
//               obscureText: obscure,
//               textInputAction: TextInputAction.done,
//               decoration: InputDecoration(
//                 labelText: "Confirm Password",
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 18),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _onSignUpPressed,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF22C55E),
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: const Text("Sign Up", style: TextStyle(fontSize: 16)),
//               ),
//             ),

//             const SizedBox(height: 20),

//             Center(
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Already have an account? ",
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                   GestureDetector(
//                     onTap: () => DefaultTabController.of(context).animateTo(0),
//                     child: const Text(
//                       "Sign In",
//                       style: TextStyle(
//                         color: Color(0xFF22C55E),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }

//   void _onSignUpPressed() {
//     FocusScope.of(context).unfocus();
//     final name = nameCtrl.text.trim();
//     final email = emailCtrl.text.trim();
//     final pass = passCtrl.text;
//     final confirm = confirmCtrl.text;

//     if (name.isEmpty || email.isEmpty || pass.isEmpty || confirm.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
//       return;
//     }
//     if (pass != confirm) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
//       return;
//     }

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text('Registered $name')));
//     // هنا تضع منطق تسجيل الحساب الحقيقي (API)
//   }
// }
 // ده بتاع كوين
 // main.dart
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth Demo',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.dark,
      home: const AuthPage(),
    );
  }
}

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.tabBackgroundColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const CustomTabBar(),
                  ),
                ),
                const SizedBox(height: 18),
                const Expanded(
                  child: TabBarView(children: [SignInForm(), SignUpForm()]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      indicator: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(7),
      ),
      labelColor: Colors.white,
      indicatorWeight: 5.0,
      indicatorSize: TabBarIndicatorSize.tab,
      unselectedLabelColor: Colors.grey[400],
      tabs: const [
        Tab(text: AppStrings.signInTab),
        Tab(text: AppStrings.signUpTab),
      ],
    );
  }
}

/* ------------------ Sign In ------------------ */
class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppStyles.pagePadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.signInTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            CustomTextField(
              controller: _emailController,
              labelText: AppStrings.emailLabel,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              focusNode: _emailFocus,
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_passwordFocus),
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _passwordController,
              labelText: AppStrings.passwordLabel,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              focusNode: _passwordFocus,
              onFieldSubmitted: (_) => _handleSignIn(),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () =>
                      _showSnackBar(AppStrings.forgotPasswordMessage),
                  child: Text(
                    AppStrings.forgotPassword,
                    style: AppStyles.linkTextStyle,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      _showSnackBar(AppStrings.signInWithMobileMessage),
                  child: Text(
                    AppStrings.signInWithMobile,
                    style: AppStyles.linkTextStyle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: CustomElevatedButton(
                onPressed: _handleSignIn,
                text: AppStrings.signIn,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                AppStrings.orLoginWith,
                style: AppStyles.subtitleTextStyle,
              ),
            ),
            const SizedBox(height: 12),
            const SocialLoginButtons(),
            const SizedBox(height: 22),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.noAccount,
                    style: AppStyles.subtitleTextStyle,
                  ),
                  GestureDetector(
                    onTap: () => DefaultTabController.of(context).animateTo(1),
                    child: Text(
                      AppStrings.signUp,
                      style: AppStyles.linkTextStyle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  void _handleSignIn() {
    FocusScope.of(context).unfocus();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showSnackBar(AppStrings.fillAllFieldsMessage);
      return;
    }

    _showSnackBar('${AppStrings.signingInMessage} $email');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

/* ------------------ Sign Up ------------------ */
class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppStyles.pagePadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.signUpTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _nameController,
              labelText: AppStrings.fullNameLabel,
              textInputAction: TextInputAction.next,
              focusNode: _nameFocus,
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_emailFocus),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _emailController,
              labelText: AppStrings.emailLabel,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              focusNode: _emailFocus,
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_passwordFocus),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _passwordController,
              labelText: AppStrings.passwordLabel,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.next,
              focusNode: _passwordFocus,
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_confirmPasswordFocus),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _confirmPasswordController,
              labelText: AppStrings.confirmPasswordLabel,
              obscureText: _obscureConfirmPassword,
              textInputAction: TextInputAction.done,
              focusNode: _confirmPasswordFocus,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () => setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                ),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: CustomElevatedButton(
                onPressed: _handleSignUp,
                text: AppStrings.signUp,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.alreadyHaveAccount,
                    style: AppStyles.subtitleTextStyle,
                  ),
                  GestureDetector(
                    onTap: () => DefaultTabController.of(context).animateTo(0),
                    child: Text(
                      AppStrings.signIn,
                      style: AppStyles.linkTextStyle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  void _handleSignUp() {
    FocusScope.of(context).unfocus();
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      _showSnackBar(AppStrings.fillAllFieldsMessage);
      return;
    }

    if (password != confirmPassword) {
      _showSnackBar(AppStrings.passwordMismatchMessage);
      return;
    }

    _showSnackBar('${AppStrings.registeredMessage} $name');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

/* ------------------ Widgets ------------------ */
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final FocusNode? focusNode;
  final Function(String)? onFieldSubmitted;
  final bool obscureText;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.keyboardType,
    required this.textInputAction,
    this.focusNode,
    this.onFieldSubmitted,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(labelText: labelText, suffixIcon: suffixIcon),
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }
}

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.facebook),
          label: Text(AppStrings.facebook),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(width: 10),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.g_mobiledata, size: 26),
          label: Text(AppStrings.google),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}

/* ------------------ Constants & Themes ------------------ */
class AppColors {
  static const primaryColor = Color(0xFF22C55E);
  static const backgroundColor = Color(0xFF0F1720);
  static const inputFillColor = Color(0xFF111827);
  static const tabBackgroundColor = Colors.black87;
}

class AppThemes {
  static final lightTheme = ThemeData(
    primaryColor: AppColors.primaryColor,
    inputDecorationTheme: _inputDecoration,
    elevatedButtonTheme: _elevatedButtonTheme,
    outlinedButtonTheme: _outlinedButtonTheme,
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.backgroundColor,
    inputDecorationTheme: _inputDecoration,
    elevatedButtonTheme: _elevatedButtonTheme,
    outlinedButtonTheme: _outlinedButtonTheme,
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    ),
  );

  static final _inputDecoration = InputDecorationTheme(
    filled: true,
    fillColor: AppColors.inputFillColor,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  );

  static final _elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );

  static final _outlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}

class AppStyles {
  static const pagePadding = EdgeInsets.all(16.0);
  static final linkTextStyle = TextStyle(color: AppColors.primaryColor);
  static const subtitleTextStyle = TextStyle(color: Colors.grey);
}

/* ------------------ Strings ------------------ */
class AppStrings {
  // Tab titles
  static const signInTab = "Sign In";
  static const signUpTab = "Sign Up";

  // Page titles
  static const signInTitle = "Sign in";
  static const signUpTitle = "Create account";

  // Labels
  static const emailLabel = "Email";
  static const passwordLabel = "Password";
  static const confirmPasswordLabel = "Confirm Password";
  static const fullNameLabel = "Full name";

  // Buttons
  static const signIn = "Sign In";
  static const signUp = "Sign Up";
  static const facebook = "Facebook";
  static const google = "Google";

  // Links
  static const forgotPassword = "Forgot Password?";
  static const signInWithMobile = "Sign in with mobile";
  static const alreadyHaveAccount = "Already have an account? ";
  static const noAccount = "Don't have an account? ";

  // Messages
  static const orLoginWith = "Or login with";
  static const forgotPasswordMessage = 'Forgot password tapped';
  static const signInWithMobileMessage = 'Sign in with mobile tapped';
  static const fillAllFieldsMessage = 'Please fill all fields';
  static const signingInMessage = 'Signing in with';
  static const registeredMessage = 'Registered';
  static const passwordMismatchMessage = 'Passwords do not match';
}

