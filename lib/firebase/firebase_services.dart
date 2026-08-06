import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/models/catagory_model.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/user/viewmodels/shared_prefences.dart';
import 'package:foodiez/user/views/catagories.dart';


class FirebaseServices {
  static FirebaseFirestore firestore=FirebaseFirestore.instance;
  static FirebaseAuth auth = FirebaseAuth.instance;
  SharedPrefHelper sharedPrefHelper = SharedPrefHelper();
  static User? user = FirebaseAuth.instance.currentUser;

  CollectionReference foods = FirebaseFirestore.instance.collection('Foods');
  CollectionReference orders = FirebaseFirestore.instance.collection('Request');

  Future<String?> getUserName() async {
    User? user = auth.currentUser;
    if (user == null) return null;

    var doc = await firestore
        .collection('users')
        .doc(user.uid)
        .get();
    return doc.exists ? doc["uName"] : null;
  }
  Future<void> updateOrderIsReady(String id) async {
    await orders.doc(id).update({
      'isReady': true,
    });
  }
}
