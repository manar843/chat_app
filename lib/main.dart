import 'package:chat_app/view_model/app_brain.dart';
import 'package:chat_app/views/email_verification_screen.dart';
import 'package:chat_app/views/home_screen.dart';
import 'package:chat_app/views/private_chat.dart';
import 'package:chat_app/views/reset_password_screen.dart';
import 'package:chat_app/views/sign_in_screen.dart';
import 'package:chat_app/views/sign_up_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
final AppBrain appBrain =AppBrain();
void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // await Firebase.initializeApp();
  // print("Firebase initialized");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       debugShowCheckedModeBanner: false,

      home: FirebaseAuth.instance.currentUser == null ? SignUpScreen() : FirebaseAuth.instance.currentUser?.emailVerified ?? false ? HomeScreen() : EmailVerificationScreen(),
 routes: {
  // PrivateChatScreen.routeName : (context) => PrivateChatScreen(),
    SignUpScreen.routeName: (context) => SignUpScreen(),
    SignInScreen.routeName: (context) => SignInScreen(),
    ResetPasswordScreen.routeName: (context) => ResetPasswordScreen(),
    HomeScreen.routeName: (context) => HomeScreen(),
    EmailVerificationScreen.routeName: (context) => EmailVerificationScreen(),
 },
     );
  }
}
