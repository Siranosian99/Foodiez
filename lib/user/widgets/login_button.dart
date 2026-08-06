import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  final String Btext;
  final VoidCallback onPressed;

  // Constructor to accept button text and onPressed callback function
  const LoginButton({
    Key? key,
    required this.Btext,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,  // Trigger the callback function when pressed
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0), // Adjust padding
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0), // Rounded corners for the button
        ),
        backgroundColor: Colors.black, // Use the theme primary color for the button
      ),
      child: Text(
        Btext,
        style: TextStyle(
          fontSize: 16.0,  // Set a readable font size
          fontWeight: FontWeight.bold,  // Make the text bold
          color: Colors.amber,  // Set the text color to white
        ),
      ),
    );
  }
}
