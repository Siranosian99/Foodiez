import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

mixin TopicMixin<T extends StatefulWidget> on State<T> {
  final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  @override
  void initState() {
    super.initState();
    subscribeToTopic();
  }

  Future<void> subscribeToTopic() async {
    try {
      await _firebaseMessaging.subscribeToTopic('all_users');
      debugPrint('Subscribed to topic: all_users');
    } catch (e) {
      debugPrint('Topic subscription error: $e');
    }
  }
}