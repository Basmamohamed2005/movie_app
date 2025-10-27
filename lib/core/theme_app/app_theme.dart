import 'package:flutter/material.dart';
import 'package:movies_app/core/theme_app/app_colors.dart';


class AppTheme {
  static ThemeData theme =  ThemeData(
    colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.gold,
        onPrimary: AppColors.black,
        secondary: Colors.black,
        onSecondary: Colors.white,
        error: Colors.red,
        onError: Colors.white,
        surface: Colors.black,
        onSurface: Colors.white),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16)
        ),
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.black,
        
       
        
      )
    )
  );


}