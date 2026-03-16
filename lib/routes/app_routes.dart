/// Centralized route name constants.
///
/// Every named route in the app is defined here as a static string
/// so navigation calls remain type-safe and refactor-friendly.
abstract class AppRoutes {
  static const String home = '/home';
  static const String profile = '/profile';
  static const String comments = '/comments';
  static const String storyView = '/story-view';
  static const String directMessages = '/direct-messages';
  static const String explore = '/explore';
  static const String notifications = '/notifications';
}
