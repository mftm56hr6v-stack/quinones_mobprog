import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color brandPrimary = Color(0xFFFF1744);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color darkGrey = Color(0xFFB3B3B3);
  static const Color grey = Color(0xFF8E8E8E);
  static const Color lightGrey = Color(0xFF282828);
  static const Color surface = Color(0xFF181818);
  static const Color border = Color(0xFF343434);
  static const Color background = Color(0xFF0B0B0B);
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
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(color: AppColors.textPrimary);

  static const TextStyle secondary = TextStyle(color: AppColors.darkGrey);
}
