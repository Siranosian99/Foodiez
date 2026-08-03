// import 'dart:convert';
// import 'dart:js/js_wasm.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_js/flutter_js.dart';
// import 'package:http/http.dart' as http;
//
// class NotificationServiceTopic {
//   final JavascriptRuntime jsRuntime = getJavascriptRuntime();
//   @JS()
//   external String get name;
//
//   Future<void> sendNotification(String title, String body) async {
//     final url = Uri.parse('http://localhost:3000/send-notification');
//
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({'title': title, 'body': body}),
//     );
//
//     if (response.statusCode == 200) {
//       print('✅ Notification sent successfully');
//     } else {
//       print('❌ Failed to send notification: ${response.body}');
//     }
//   }
//
// }
