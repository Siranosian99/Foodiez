import 'package:flutter/material.dart';

class PasswordDisplay extends StatefulWidget {
  final String password;
  const PasswordDisplay({super.key, required this.password});

  @override
  _PasswordDisplayState createState() => _PasswordDisplayState();
}

class _PasswordDisplayState extends State<PasswordDisplay> {
  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            isHidden ? '********' : widget.password,
            style: TextStyle(color: Colors.grey[700]),
          ),
        ),
        IconButton(
          icon: Icon(isHidden ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              isHidden = !isHidden;
            });
          },
        ),
      ],
    );
  }
}