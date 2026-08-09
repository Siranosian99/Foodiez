import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../views/password_display.dart';

Widget buildPasswordRow(String label, String value) {
  return Row(
    children: [
      Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(width: 5),
      Expanded(child: PasswordDisplay(password: value)),
      IconButton(
        icon: Icon(Icons.copy, color: Colors.blue),
        onPressed: () {
          Clipboard.setData(ClipboardData(text: value));
          print("$label copied!");
        },
      ),
    ],
  );
}
