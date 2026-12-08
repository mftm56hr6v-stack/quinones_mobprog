import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color darkGrey = Color(0xFF65676B);
  static const Color grey = Color(0xFF8A8D91);
  static const Color lightGrey = Color(0xFFF0F2F5);
  static const Color border = Color(0xFFCED0D4);
  static const Color background = Color(0xFFF0F2F5);
}

class AppSpacing {
  AppSpacing._();

  static const double small = 8;
  static const double medium = 12;
  static const double large = 16;
}

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle name = TextStyle(
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static const TextStyle body = TextStyle(color: AppColors.black);

  static const TextStyle secondary = TextStyle(color: AppColors.darkGrey);
}
