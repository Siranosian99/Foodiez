import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/user/views/login_screen.dart';

import '../../core/constants/route_names.dart';
import '../../user/views/catagories.dart';
import '../firebase_services.dart';

class LoginSignUpCrud{


Future<void> loginAccount(
    String email, String password, BuildContext ctx) async {
  try {
    UserCredential userCredential = await FirebaseServices.auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Check if the user's email is verified
    if (!userCredential.user!.emailVerified) {
      if(!ctx.mounted) return;
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(content: Text('Verify Email')),
      );
    } else {
      if(!ctx.mounted) return;
      Navigator.push(
          ctx,
          MaterialPageRoute(
            builder: (ctx) => const LoginSignup(),
          ));
      final user = FirebaseAuth.instance.currentUser;
      final token = await FirebaseMessaging.instance.getToken();

      if (token == null) return;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user?.uid)
          .set({
        'uToken': FieldValue.arrayUnion([token]),
      }, SetOptions(merge: true));
      print('Login successful!');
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
  if(!context.mounted) return;
  Navigator.pushReplacementNamed(
      context, RouteNames.login); // Navigate to login screen
}

// Future<void> signInWithPhone(String phoneNumber) async {
//   FirebaseAuth auth = FirebaseAuth.instance;
//
//   await auth.verifyPhoneNumber(
//     phoneNumber: phoneNumber,
//     verificationCompleted: (PhoneAuthCredential credential) async {
//       // Automatically sign in the user
//       await auth.signInWithCredential(credential);
//       print("User signed in automatically");
//     },
//     verificationFailed: (FirebaseAuthException e) {
//       // Handle failure
//       print("Verification failed: ${e.message}");
//     },
//     codeSent: (String verificationId, int? resendToken) {
//       // Save the verification ID to use for OTP verification
//       print("Code sent: $verificationId");
//     },
//     codeAutoRetrievalTimeout: (String verificationId) {
//       // Handle timeout
//       print("Code auto retrieval timeout: $verificationId");
//     },
//   );
// }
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
  }}