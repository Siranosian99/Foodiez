import 'dart:async';
import 'package:flutter/material.dart';

import '../admin_app/screens/orders_screen.dart';

mixin TimerMixin<T extends StatefulWidget> on State<T> {
  PreparingMethod? selectedMethod;
  Timer? timer;
  int elapsedSeconds = 0; // Start from 0
  String formattedTime = "00-00";

  void startTimer() {
    timer?.cancel(); // Ensure previous timers are canceled
    setState(() {
      elapsedSeconds = 0; // Reset to 0 when starting
      formattedTime = formatTimer(elapsedSeconds);
    });

    timer = Timer.periodic(Duration(seconds: 1), (timer) { // Run every 1 second
      setState(() {
        elapsedSeconds++;
        formattedTime = formatTimer(elapsedSeconds);
      });
    });
  }

  void stopTimer() {
    timer?.cancel();
    setState(() {
      formattedTime = "00-00"; // Reset timer display
    });
  }

  String formatTimer(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}-${remainingSeconds.toString().padLeft(2, '0')}";
  }
}
