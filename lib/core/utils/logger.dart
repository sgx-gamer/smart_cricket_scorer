import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Structured logging wrapper. Never use bare `print()` in this codebase
/// (Coding Standards: "Avoid unnecessary print statements"). Production
/// builds are automatically silenced via [kReleaseMode].
class AppLogger {
  AppLogger._();

  static void debug(String message, {String tag = 'SCS'}) {
    if (!kReleaseMode) {
      developer.log(message, name: tag, level: 500);
    }
  }

  static void info(String message, {String tag = 'SCS'}) {
    if (!kReleaseMode) {
      developer.log(message, name: tag, level: 800);
    }
  }

  static void warning(String message, {String tag = 'SCS'}) {
    if (!kReleaseMode) {
      developer.log(message, name: tag, level: 900);
    }
  }

  static void error(
    String message, {
    String tag = 'SCS',
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: tag,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
    // Phase 12 (Testing/QA) or Crashlytics wiring can hook in here
    // without changing any call site across the codebase.
  }
}
