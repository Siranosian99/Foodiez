import 'package:flutter/material.dart';

mixin NavigatorMixin<T extends StatefulWidget> on State<T> {
  void navigateTo(String routeName, {Object? arguments}) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      routeName,
          (route) => false,
    );
  }

  void replaceWith(String routeName, {Object? arguments}) {
    Navigator.of(context).pushReplacementNamed(routeName, arguments: arguments);
  }

  void goBack() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }
}
