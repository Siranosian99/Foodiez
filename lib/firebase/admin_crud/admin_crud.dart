import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/firebase/firebase_services.dart';

import '../../core/constants/route_names.dart';


class AdminCrud{
  CollectionReference admin=FirebaseServices.firestore
      .collection('admin');
  Future<void> registerUserAdmin(String email, String password) async {
    UserCredential userCredential = await FirebaseServices.auth
        .createUserWithEmailAndPassword(email: email, password: password);
    FirebaseServices.user?.sendEmailVerification();
    // Set default role to "user"
    await admin
        .doc(userCredential.user!.uid)
        .set({
      'email': email,
      'password': password,
      'role': 'default', // Default role
    });
  }

  Future<void> signInUserAdmin(
      String email, String password, BuildContext context) async {
    try {
      UserCredential userCredential = await FirebaseServices.auth
          .signInWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      if (user != null) {
        // Fetch user role from Firestore
        DocumentSnapshot userDoc = await admin
            .doc(user.uid)
            .get();

        if (userDoc.exists) {
          String role = userDoc['role']; // Get user role from Firestore
          if (role == 'admin' && user.emailVerified) {
            Navigator.pushReplacementNamed(context, RouteNames.adminCategory);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content:
                  Text("You are Not Admin or Not VERIFIED your email")),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("User data not found!")),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed: ${e.toString()}")),
      );
    }
  }
}