import 'package:flutter/material.dart';

class AppColors {
  // Primary dark green colors (from Navel UI kit)
  static const Color background = Color(0xFF1A2E2A);
  static const Color backgroundDark = Color(0xFF0F1E1B);
  static const Color cardBackground = Color(0xFF1E3530);
  static const Color surfaceColor = Color(0xFF243D38);

  // Accent gold/amber color
  static const Color accent = Color(0xFFD4A843);
  static const Color accentLight = Color(0xFFE8C06A);
  static const Color accentDark = Color(0xFFB8892A);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0C4BE);
  static const Color textHint = Color(0xFF6B8A84);

  // Input field colors
  static const Color inputBackground = Color(0xFF243D38);
  static const Color inputBorder = Color(0xFF2E4E48);
  static const Color inputBorderFocused = Color(0xFFD4A843);

  // Button colors
  static const Color buttonPrimary = Color(0xFFD4A843);
  static const Color buttonText = Color(0xFF1A2E2A);

  // Indicator colors
  static const Color indicatorActive = Color(0xFFD4A843);
  static const Color indicatorInactive = Color(0xFF2E4E48);

  // Social button colors
  static const Color socialButtonBg = Color(0xFF1E3530);
  static const Color socialButtonBorder = Color(0xFF2E4E48);

  // Divider
  static const Color divider = Color(0xFF2E4E48);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.accent,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.accentLight,
        surface: AppColors.surfaceColor,
        background: AppColors.background,
        onPrimary: AppColors.buttonText,
        onSecondary: AppColors.buttonText,
        onSurface: AppColors.textPrimary,
        onBackground: AppColors.textPrimary,
      ),
      fontFamily: 'Poppins',
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          height: 1.2,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          height: 1.3,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1.3,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.buttonText,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorderFocused, width: 1.5),
        ),
        hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonPrimary,
          foregroundColor: AppColors.buttonText,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}