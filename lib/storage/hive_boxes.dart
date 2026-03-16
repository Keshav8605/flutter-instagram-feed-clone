// Centralises every Hive box name used in the application.

abstract class HiveBoxes {
  // Feed Posts
  /// Stores a cached list of [PostModel] objects for instant feed
  /// display on cold-start (before any network call completes).
  static const String postsBox = 'posts_box';

  // User Profile
  /// Stores the current logged-in user's profile data as a
  /// [UserModel] so it is available offline and on every screen.
  static const String userBox = 'user_box';
}
