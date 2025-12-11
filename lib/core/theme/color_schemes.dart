import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xff217CF3);
  static const secondary = Color(0xff262A35);

  static const primaryText = Color(0xff262A35);
  static const secondaryText = Color(0xffB3B6BE);

  // اگر رنگ های دیگری خواستی بعداً اضافه می‌کنیم
}

final ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.primary,
  onPrimary: Colors.white,
  secondary: AppColors.secondary,
  onSecondary: Colors.white,
  background: Colors.white,
  onBackground: AppColors.primaryText,
  surface: Colors.white,
  onSurface: AppColors.primaryText,
  error: Colors.red,
  onError: Colors.white,
);
