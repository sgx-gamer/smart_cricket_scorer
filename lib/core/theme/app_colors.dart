import 'package:flutter/material.dart';

/// Official Smart Cricket Scorer color system.
/// Source: UI/UX Master Prompt v1.0 — Color System section.
/// Never hardcode a color value outside this file.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFFD32F2F); // Cricket Red
  static const Color secondary = Color(0xFFFFFFFF); // White

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Text
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textPrimaryDark = Color(0xFFF5F5F5);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  // Semantic
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // Utility
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF2C2C2C);
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color overlay = Color(0x99000000);

  // Status badges (Live / Synced / Offline etc.)
  static const Color live = Color(0xFFE53935);
  static const Color completed = Color(0xFF4CAF50);
  static const Color upcoming = Color(0xFF2196F3);
  static const Color synced = Color(0xFF4CAF50);
  static const Color pendingSync = Color(0xFFFF9800);
  static const Color offline = Color(0xFF757575);
}
