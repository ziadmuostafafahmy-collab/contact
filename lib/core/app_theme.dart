import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(width: 2, color: color),
  );

  static ThemeData get theme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBlue,


    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.gold,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.gold,
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.normal,
        color: AppColors.gold,
      ),
    ),


    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.darkBlue,
        textStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.normal,
        ),
        overlayColor: Colors.transparent,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    ),


    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkBlue,
      contentPadding: const EdgeInsets.all(16),
      hintStyle: const TextStyle(fontSize: 16, color: AppColors.lightBlue),
      border: _border(AppColors.gold),
      enabledBorder: _border(AppColors.gold),
      focusedBorder: _border(AppColors.gold),
      errorBorder: _border(AppColors.red),
      focusedErrorBorder: _border(AppColors.red),
    ),

   
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.gold,
    ),
  );
}