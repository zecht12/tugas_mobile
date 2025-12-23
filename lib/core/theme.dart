import 'package:flutter/material.dart';

class AppColor {
  static const Color primaryBlue = Color(0xFF3366FF);
  static const Color backgroundBlue = Color(0xFFB0CFFF);
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textGray = Color(0xFF8C8C8C);
}

class AppTextStyle {
  static const TextStyle title = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColor.textDark,
  );
}