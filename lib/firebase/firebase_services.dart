import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FirebaseServices {
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static FirebaseAuth auth = FirebaseAuth.instance;
  static User? user = FirebaseAuth.instance.currentUser;

  CollectionReference<Map<String, dynamic>> foods =
  FirebaseFirestore.instance.collection('Foods');

  CollectionReference<Map<String, dynamic>> orders =
  FirebaseFirestore.instance.collection('Request');

  Future<String?> getUserName() async {
    final user = auth.currentUser;

    if (user == null) return null;

    final doc = await firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) return null;

    return doc.data()?['uName'] as String?;
  }

  Future<String?> getUserDocId(String orderId) async {
    final doc = await orders.doc(orderId).get();

    if (!doc.exists) return null;

    return doc.data()?['uid'] as String?;
  }
  Future<List<String>> getUserTokens(String userId) async {
    final doc = await firestore
        .collection('users')
        .doc(userId)
        .get();

    if (!doc.exists) return [];

    final data = doc.data();

    if (data == null || data['uToken'] == null) {
      return [];
    }
    return List<String>.from(data['uToken']);

  }
  Future<void> updateOrderIsReady(String id) async {
    await orders.doc(id).update({
      'isReady': true,
    });
  }
}