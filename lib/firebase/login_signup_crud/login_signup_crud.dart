import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/user/views/login_screen.dart';

import '../../core/constants/route_names.dart';
import '../firebase_services.dart';

class LoginSignUpCrud {
  Future<void> loginAccount(
      String email, String password, BuildContext ctx) async {
    try {
      UserCredential userCredential =
          await FirebaseServices.auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Check if the user's email is verified
      if (!userCredential.user!.emailVerified) {
        if (!ctx.mounted) return;
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(content: Text('Verify Email')),
        );
      } else {
        if (!ctx.mounted) return;
        Navigator.pushAndRemoveUntil(
          ctx,
          MaterialPageRoute(
            builder: (ctx) => const LoginSignup(),
          ),
          (route) => false,
        );
        final user = FirebaseAuth.instance.currentUser;
        final token = await FirebaseMessaging.instance.getToken();

        if (token == null) return;

        await FirebaseFirestore.instance
            .collection('users')
            .doc(user?.uid)
            .set({
          'uToken': FieldValue.arrayUnion([token]),
        }, SetOptions(merge: true));
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      } else {
        print('Error: ${e.message}');
      }
    }
  }

  Future<void> signOut(BuildContext context) async {
    await FirebaseServices.auth.signOut();
    if (!context.mounted) return;
    Navigator.pushReplacementNamed(
        context, RouteNames.login); // Navigate to login screen
  }


  void checkSignIn() {
    FirebaseServices.auth.authStateChanges().listen((User? user) {
      if (user == null) {
        print('User is currently signed out!');
      } else if (user != null && user.emailVerified) {
        print('User is signed in!');
      }
    });
  }

  Future<bool> isEmailVerified() async {
    User? user = FirebaseServices.auth.currentUser;
    await user?.reload(); // Reload to get the latest status
    return user?.emailVerified ?? false;
  }
}
