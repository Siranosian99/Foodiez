import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/firebase/firebase_services.dart';

import '../../models/user_model.dart';

class UserCrud {
  CollectionReference users = FirebaseServices.firestore.collection('users');
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  String userName = '';

  Future<void> createAccount(
      String email, String password, String phone, String uName) async {
    try {
      UserCredential userCredential = await FirebaseServices.auth
          .createUserWithEmailAndPassword(email: email, password: password);
      String uid = userCredential.user!.uid;
      String? fcmToken = await _firebaseMessaging.getToken();
      UserModel userModel = UserModel(
        uid: uid,
        email: email,
        phone: phone,
        password: password,
        uToken: fcmToken.toString(),
        uName: uName,
      );
      if (FirebaseServices.auth.currentUser != null &&
          !FirebaseServices.auth.currentUser!.emailVerified) {
        await FirebaseServices.auth.currentUser?.sendEmailVerification();
      }
      await users
          .doc(uid)
          .set(userModel.toMap(userModel) as Map<String, dynamic>);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteUser(int index) async {
    QuerySnapshot snapshot = await users.get();
    List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();
    await users.doc(documentIds[index]).delete();
  }

  Future<List<UserModel>> fetchUsers() async {
    try {
      QuerySnapshot snapshot = await users.get();

      // Map each document to its data
      return snapshot.docs.map((doc) {
        // Ensure foodList is a List<Map<String, dynamic>>

        return UserModel(
          uName: doc['uName'],
          email: doc['email'],
          password: doc['password'],
          phone: doc['phone'],
          uid: doc['uid'],
          uToken: doc['uToken'],
        );
      }).toList();
    } catch (e) {
      print('Error fetching orders: $e');
      return [];
    }
  }

  Future<void> updateUser(int index, String email, String password,
      String phone, String uName) async {
    try {
      QuerySnapshot snapshot = await users.get();
      List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();
      await users.doc(documentIds[index]).update({
        'email': email,
        'password': password,
        'phone': phone,
        'uid': password,
        'uName': uName
      });
      print("Category item updated successfully!");
    } catch (e) {
      print("Error updating food item: $e");
    }
  }

  Future<void> resetPassword(
      BuildContext context, String emailController) async {
    try {
      await FirebaseServices.auth
          .sendPasswordResetEmail(email: emailController);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Password reset email sent! Check your inbox.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Future<String> fetchDataByUid() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("No user is logged in.");
        return ' ';
      }

      final documentSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      userName = documentSnapshot['uName'];
      return userName;
    } catch (e) {
      print("Error fetching data: $e");
      return ' ';
    }
  }
}
