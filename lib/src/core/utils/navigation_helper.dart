import 'package:flutter/material.dart';

mixin class NavigationHelper {
  static void help(BuildContext context, Widget yourScreen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => yourScreen),
    );
  }
}
