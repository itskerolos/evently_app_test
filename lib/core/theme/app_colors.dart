import 'package:flutter/material.dart';

abstract class AppColors {
  Color get primary;
  Color get onPrimary;
  Color get secondary;
  Color get onSecondary;
  Color get error;
  Color get onError;
  Color get surface;
  Color get onSurface;
  Brightness get brightness;

  // Extra palette tokens from your design system
  Color get disabled;
  Color get secondaryText;
  Color get inputBackground;
  Color get stroke;
}

class LightColors extends AppColors {
  @override
  Brightness get brightness => Brightness.light;

  @override
  Color get primary => const Color(0xFF0E3A99); // Main color

  @override
  Color get onPrimary => const Color(0xFFFFFFFF); // White text on dark blue

  @override
  Color get secondary => const Color(0xFF686868); // Sec text (used as secondary accent)

  @override
  Color get onSecondary => const Color(0xFFFFFFFF);

  @override
  Color get error => const Color(0xFFFF3232); // Red

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFF4F7FF); // Background

  @override
  Color get onSurface => const Color(0xFF1C1C1C); // Main text

  // Extra palette tokens
  @override
  Color get disabled => const Color(0xFFB9B9B9); // Disable

  @override
  Color get secondaryText => const Color(0xFF686868); // Sec text

  @override
  Color get inputBackground => const Color(0xFFFFFFFF); // Inputs

  @override
  Color get stroke => const Color(0xFFF0F0F0); // Stroke
}

class DarkColors extends AppColors {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get primary => const Color(0xFF457AED); // Main color

  @override
  Color get onPrimary => const Color(0xFFFFFFFF); // White text on blue

  @override
  Color get secondary => const Color(0xFFD6D6D6); // Sec text

  @override
  Color get onSecondary => const Color(0xFF000F30);

  @override
  Color get error => const Color(0xFFFF3232); // Red

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFF000F30); // Background

  @override
  Color get onSurface => const Color(0xFFFFFFFF); // Main text

  // Extra palette tokens
  @override
  Color get disabled => const Color(0xFFB9B9B9); // Disable

  @override
  Color get secondaryText => const Color(0xFFD6D6D6); // Sec text

  @override
  Color get inputBackground => const Color(0xFF001440); // Inputs

  @override
  Color get stroke => const Color(0xFF002D8F); // Stroke
}