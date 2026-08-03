import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

mixin TopicMixin<T extends StatefulWidget> on State<T> {
  FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  @override
  void initState() {
    _firebaseMessaging.subscribeToTopic("all_users").then((value) {
      print("Subscribed to topic: all_users");
    });
    super.initState();
  }
}
