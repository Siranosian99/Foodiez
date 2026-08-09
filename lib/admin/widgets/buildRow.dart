import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget buildRow(String label, String value, IconData icon) {
  return Row(
    children: [
      Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(width: 5),
      Expanded(child: Text(value, style: TextStyle(color: Colors.grey[700]))),
      IconButton(
        icon: Icon(icon, color: Colors.blue),
        onPressed: () {
          Clipboard.setData(ClipboardData(text: value));
          print("$label copied!");
        },
      ),
    ],
  );
}