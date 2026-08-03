import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

mixin fetchUserById<T extends StatefulWidget> on State<T>

{
  String userName='';
  bool isLoading=false;
Future<void> fetchDataByUid() async {
  setState(() {
    isLoading = true;
  });

  try {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      print("No user is logged in.");
      return;
    }

    // Query Firestore for documents where 'uid' matches the current user's UID
    DocumentSnapshot documentSnapshot = await FirebaseFirestore.instance.collection('users')
        .doc(user.uid).get();
    setState(() {
      userName = documentSnapshot['uName'];
      isLoading = false;
    });
  } catch (e) {
    print("Error fetching data: $e");
    setState(() {
      isLoading = false;
    });
  }
}
}