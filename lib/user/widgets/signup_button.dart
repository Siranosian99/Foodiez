import 'package:flutter/material.dart';
class SignupButton extends StatelessWidget {
  String childs;
  final VoidCallback onPressed;
  TextStyle style;
   SignupButton({super.key, required this.onPressed,required this.childs,required this.style});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child: Text(childs,style: style,));
  }
}
