import 'package:flutter/material.dart';

mixin LoadingShimmer<T extends StatefulWidget> on State<T> {
  Widget buildShimmer() {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: [Colors.amber, Colors.orange, Colors.red],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: Text(
        "Loading...",
        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}