import 'package:flutter/material.dart';
class SignupButton extends StatelessWidget {
  String childs;
  final VoidCallback onPressed;
   SignupButton({super.key, required this.onPressed,required this.childs});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child: Text(childs));
  }
}
