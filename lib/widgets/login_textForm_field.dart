import 'package:flutter/material.dart';

class LoginTextformField extends StatelessWidget {
  final TextEditingController? controller;
  final String labelText;
  final bool obscureText;
  final TextInputType ktype;
  final FormFieldValidator<String> validator;
  final ValueChanged<String>? onChanged; // Optional onChanged callback
  final InputDecoration? decoration;

  LoginTextformField({
    Key? key,
    this.controller,
    required this.validator,
    required this.labelText,
    this.decoration,
    this.obscureText = false, // Default to false for normal text fields
    required this.ktype,
    this.onChanged, // Optional onChanged
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator:validator,
      keyboardType: ktype,
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      // Pass the optional onChanged callback
      decoration: InputDecoration(
        labelText: labelText,
        hintText: 'Enter $labelText',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        contentPadding: const EdgeInsets.symmetric(
            vertical: 16.0, horizontal: 12.0),
      ),
    );
  }
}
