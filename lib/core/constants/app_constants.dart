/// Global, non-feature-specific constants for Smart Cricket Scorer.
class AppConstants {
  AppConstants._();

  static const String appName = 'Smart Cricket Scorer';
  static const String appVersion = '1.0.0';
  static const int appBuildNumber = 1;

  /// Default padding/margin unit used when [AppSpacing] constants
  /// are not granular enough for a one-off layout need.
  static const double defaultPadding = 16.0;

  /// Recommended background sync interval, per API & Synchronization spec.
  static const Duration syncInterval = Duration(minutes: 5);

  /// Splash minimum display duration so the init sequence never flashes.
  static const Duration splashMinDuration = Duration(milliseconds: 800);
}
