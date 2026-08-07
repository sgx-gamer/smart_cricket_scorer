/// Centralized asset path constants — never hardcode an asset path
/// inline in a widget (Project Rules: no hardcoded values).
class AssetConstants {
  AssetConstants._();

  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static const String _logos = 'assets/logos';
  static const String _animations = 'assets/animations';

  static const String appLogo = '$_logos/app_logo.png';
  static const String splashLogo = '$_logos/splash_logo.png';

  static const String emptyStateGeneric = '$_images/empty_generic.png';
  static const String noInternetImage = '$_images/no_internet.png';

  static const String cricketBallIcon = '$_icons/cricket_ball.png';

  static const String splashAnimation = '$_animations/splash_loading.json';
}
