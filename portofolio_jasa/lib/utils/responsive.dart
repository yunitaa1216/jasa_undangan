import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 800;
  }

  static double horizontalPadding(BuildContext context) {
    return isMobile(context) ? 22 : 80;
  }
}