import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralized typography scale. Headings are visually stronger than
/// body text per the UI/UX Master Prompt; never mix ad-hoc font sizes
/// into widgets directly — reference this scale instead.
class AppTypography {
  AppTypography._();

  static TextTheme lightTextTheme = TextTheme(
    displayLarge: _base(32, FontWeight.bold, AppColors.textPrimaryLight),
    displayMedium: _base(28, FontWeight.bold, AppColors.textPrimaryLight),
    headlineLarge: _base(24, FontWeight.bold, AppColors.textPrimaryLight),
    headlineMedium: _base(20, FontWeight.w700, AppColors.textPrimaryLight),
    headlineSmall: _base(18, FontWeight.w600, AppColors.textPrimaryLight),
    titleLarge: _base(16, FontWeight.w600, AppColors.textPrimaryLight),
    titleMedium: _base(15, FontWeight.w600, AppColors.textPrimaryLight),
    titleSmall: _base(14, FontWeight.w600, AppColors.textPrimaryLight),
    bodyLarge: _base(16, FontWeight.normal, AppColors.textPrimaryLight),
    bodyMedium: _base(14, FontWeight.normal, AppColors.textPrimaryLight),
    bodySmall: _base(12, FontWeight.normal, AppColors.textSecondaryLight),
    labelLarge: _base(14, FontWeight.w600, AppColors.textPrimaryLight),
    labelMedium: _base(12, FontWeight.w500, AppColors.textSecondaryLight),
    labelSmall: _base(11, FontWeight.w500, AppColors.textSecondaryLight),
  );

  static TextTheme darkTextTheme = TextTheme(
    displayLarge: _base(32, FontWeight.bold, AppColors.textPrimaryDark),
    displayMedium: _base(28, FontWeight.bold, AppColors.textPrimaryDark),
    headlineLarge: _base(24, FontWeight.bold, AppColors.textPrimaryDark),
    headlineMedium: _base(20, FontWeight.w700, AppColors.textPrimaryDark),
    headlineSmall: _base(18, FontWeight.w600, AppColors.textPrimaryDark),
    titleLarge: _base(16, FontWeight.w600, AppColors.textPrimaryDark),
    titleMedium: _base(15, FontWeight.w600, AppColors.textPrimaryDark),
    titleSmall: _base(14, FontWeight.w600, AppColors.textPrimaryDark),
    bodyLarge: _base(16, FontWeight.normal, AppColors.textPrimaryDark),
    bodyMedium: _base(14, FontWeight.normal, AppColors.textPrimaryDark),
    bodySmall: _base(12, FontWeight.normal, AppColors.textSecondaryDark),
    labelLarge: _base(14, FontWeight.w600, AppColors.textPrimaryDark),
    labelMedium: _base(12, FontWeight.w500, AppColors.textSecondaryDark),
    labelSmall: _base(11, FontWeight.w500, AppColors.textSecondaryDark),
  );

  static TextStyle _base(double size, FontWeight weight, Color color) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.3,
    );
  }
}
