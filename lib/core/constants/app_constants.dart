/// Application-wide constants used across the project.
///
/// Centralizes magic strings, URLs, dimensions, and asset paths
/// to ensure consistency and easy maintenance.
abstract class AppConstants {
  // App Info
  static const String appName = 'Instagram';

  // API / Network
  static const String baseUrl = 'https://api.example.com';
  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Placeholder Assets
  static const String placeholderAvatar =
      'https://i.pravatar.cc/150';
  static const String placeholderPost =
      'https://picsum.photos/500/500';

  // Dimensions
  static const double storyCircleSize = 62.0;
  static const double storyBorderWidth = 2.5;
  static const double postAvatarSize = 32.0;
  static const double bottomNavHeight = 50.0;

  // Pagination
  static const int feedPageSize = 10;

  // Asset Paths
  static const String iconsPath = 'assets/icons';
  static const String imagesPath = 'assets/images';
}
