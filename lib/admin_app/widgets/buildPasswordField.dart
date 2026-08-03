
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget buildPasswordField(String label, TextEditingController controller) {
  ValueNotifier<bool> isObscure = ValueNotifier(true);

  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: ValueListenableBuilder(
      valueListenable: isObscure,
      builder: (context, bool isHidden, child) {
        return TextField(
          controller: controller,
          obscureText: isHidden,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(isHidden ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => isObscure.value = !isObscure.value,
                ),
                IconButton(
                  icon: Icon(Icons.copy),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: controller.text));
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$label copied!")));
                  },
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
