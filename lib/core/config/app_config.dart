/// Build-time environment configuration.
enum Environment { dev, staging, prod }

class AppConfig {
  AppConfig._();

  static Environment environment = Environment.dev;

  static bool get isDev => environment == Environment.dev;
  static bool get isStaging => environment == Environment.staging;
  static bool get isProd => environment == Environment.prod;

  /// Enables the Isar Inspector and verbose logging in non-prod builds.
  static bool get enableDebugTools => !isProd;
}
