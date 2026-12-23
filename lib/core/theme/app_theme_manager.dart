import 'package:evently_john/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppThemeManager {
  AppColors appColors;
  AppThemeManager(this.appColors);
  ThemeData get theme => ThemeData(
    scaffoldBackgroundColor: appColors.surface,
    appBarTheme: AppBarThemeData(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: appColors.primary
    ),
    colorScheme: ColorScheme(
        brightness: appColors.brightness,
        primary: appColors.primary,
        onPrimary: appColors.onPrimary,
        secondary: appColors.secondary,
        onSecondary: appColors.onSecondary,
        error: appColors.error,
        onError: appColors.onError,
        surface: appColors.surface,
        onSurface: appColors.onSurface
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        color: appColors.secondaryText,
        fontWeight: .w600
      ),
      titleMedium: TextStyle(
        fontSize: 22,
        color:appColors.onSurface,
        fontWeight: .w600
      ),
      titleSmall: TextStyle(
        fontSize: 20,
        color: appColors.secondaryText,
        fontWeight: .w600
      ),
      labelLarge: TextStyle(
        fontSize: 22,
        color: appColors.secondaryText,
        fontWeight: .w600
      ),
      labelMedium: TextStyle(
        fontSize: 20,
        color: appColors.secondaryText,
        fontWeight: .w600
      ),
      labelSmall: TextStyle(
        fontSize: 18,
        color: appColors.secondaryText,
        fontWeight: .w600
      ),
      bodyLarge: TextStyle(
          fontSize: 16,
          color: appColors.secondaryText,
          fontWeight: .w600
      ),
      bodyMedium: TextStyle(
          fontSize: 14,
          color: appColors.secondaryText,
          fontWeight: .w600
      ),
      bodySmall: TextStyle(
          fontSize: 12,
          color: appColors.secondaryText,
          fontWeight: .w600
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: FilledButton.styleFrom(
          backgroundColor: appColors.surface,
          foregroundColor: appColors.primary,
          textStyle: TextStyle(fontWeight: .bold,fontSize: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16),side: BorderSide(width: 1,color: appColors.stroke)),
          padding: EdgeInsets.all(16),
          minimumSize: Size(double.infinity, 56)
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: appColors.inputBackground,
      contentPadding: EdgeInsets.all(16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide(color: appColors.stroke,width: 1)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide(color: appColors.stroke,width: 1)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide(color: appColors.stroke,width: 1)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide(color: appColors.error,width: 1)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide(color: appColors.error,width: 1)),
      prefixIconColor: appColors.disabled,
      suffixIconColor: appColors.disabled,
      hintStyle: TextStyle(color: appColors.secondaryText,fontSize: 16),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: appColors.primary,
        foregroundColor: appColors.onPrimary,
        textStyle: TextStyle(fontWeight: .bold,fontSize: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
        padding: EdgeInsets.all(16),
        minimumSize: Size(double.infinity, 56)
      ),
    ),
  );
}