import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

String formatDate(Timestamp timestamp) {
  DateTime date = timestamp.toDate();
  return DateFormat('yyyy-MM-dd HH:mm:ss').format(date); // Example: 2025-02-16 14:30:45
}

