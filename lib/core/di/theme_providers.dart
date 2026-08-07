import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../enums/app_theme_mode.dart';

/// Holds the user's theme preference. Defaults to system.
/// Phase 10 (Settings) will persist this via the Settings repository;
/// Phase 0 keeps it in-memory only so `MaterialApp` has a real,
/// switchable source of truth from day one.
class ThemeModeNotifier extends Notifier<AppThemeMode> {
  @override
  AppThemeMode build() => AppThemeMode.system;

  void setMode(AppThemeMode mode) => state = mode;
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, AppThemeMode>(ThemeModeNotifier.new);
