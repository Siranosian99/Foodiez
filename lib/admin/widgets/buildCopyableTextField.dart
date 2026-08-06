

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget buildCopyableTextField(BuildContext context, String label, TextEditingController controller, {bool readOnly = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      readOnly: readOnly,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        suffixIcon: IconButton(
          icon: Icon(Icons.copy),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: controller.text));
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$label copied!")));
          },
        ),
      ),
    ),
  );
}
