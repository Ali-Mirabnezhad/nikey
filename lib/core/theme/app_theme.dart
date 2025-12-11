import 'package:flutter/material.dart';
import 'package:nikey/core/theme/text_theme.dart';
import 'color_schemes.dart';


class AppTheme {
  static ThemeData light = ThemeData(
    
    useMaterial3: true,
    fontFamily: AppTextStyle.fontFamily,
    colorScheme: lightColorScheme,
    textTheme: TextTheme(
      bodyMedium: AppTextStyle.bodyRegular,
      labelSmall: AppTextStyle.caption,
      headlineLarge: AppTextStyle.headline,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.primaryText,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppTextStyle.headline,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: AppTextStyle.bodyRegular,
      ),
    ),
  );
}
