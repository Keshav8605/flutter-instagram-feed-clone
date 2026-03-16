import 'package:hive_flutter/hive_flutter.dart';

import '../data/models/media_item_model.dart';
import '../data/models/post_model.dart';
import '../data/models/story_model.dart';
import '../data/models/user_model.dart';
import 'hive_boxes.dart';

/// Singleton that manages the Hive database lifecycle.
class HiveService {
  // Singleton
  HiveService._();
  static final HiveService instance = HiveService._();

  // Box references
  late Box<PostModel> _postsBox;
  late Box<dynamic> _userBox;

  Box<PostModel> get postsBox => _postsBox;
  Box<dynamic> get userBox => _userBox;

  // STEP 1 — initHive()
  Future<void> initHive() async {
    await Hive.initFlutter();
  }

  // STEP 2 — registerAdapters()
  void registerAdapters() {
    Hive.registerAdapter(UserModelAdapter());       // typeId: 0
    Hive.registerAdapter(MediaTypeAdapter());        // typeId: 1
    Hive.registerAdapter(MediaItemModelAdapter());   // typeId: 2
    Hive.registerAdapter(StoryModelAdapter());       // typeId: 3
    Hive.registerAdapter(PostModelAdapter());        // typeId: 4
  }

  // STEP 3 — openBoxes()
  Future<void> openBoxes() async {
    _postsBox = await Hive.openBox<PostModel>(HiveBoxes.postsBox);
    _userBox = await Hive.openBox<dynamic>(HiveBoxes.userBox);
  }

  // CONVENIENCE — init()
  Future<void> init() async {
    await initHive();
    registerAdapters();
    await openBoxes();
  }

  // POST CACHING

  /// Saves a list of [PostModel] objects to the local cache.
  ///
  /// The box is **cleared first** so stale entries do not linger.
  /// Each post is stored with its unique `id` as the key, which
  /// also enables single-post lookups via [getCachedPost].
  Future<void> cachePosts(List<PostModel> posts) async {
    await _postsBox.clear();
    final Map<String, PostModel> entries = {
      for (final post in posts) post.id: post,
    };
    await _postsBox.putAll(entries);
  }

  /// Returns all cached posts as an ordered list.
  ///
  /// If no posts have been cached yet, returns an empty list
  /// so the UI can show a shimmer / loading state instead of
  /// crashing on a null.
  List<PostModel> getCachedPosts() {
    return _postsBox.values.toList();
  }

  /// Returns a single cached post by its [id], or `null` if not found.
  PostModel? getCachedPost(String id) {
    return _postsBox.get(id);
  }

  /// Updates a single post in the cache (e.g. after a like/save toggle).
  ///
  /// Avoids a full cache rebuild — only the changed entry is written.
  Future<void> updateCachedPost(PostModel post) async {
    await _postsBox.put(post.id, post);
  }

  /// Removes a single post from the cache.
  Future<void> removeCachedPost(String postId) async {
    await _postsBox.delete(postId);
  }

  /// Returns `true` if the cache contains at least one post.
  bool get hasCachedPosts => _postsBox.isNotEmpty;

  /// Number of posts currently cached.
  int get cachedPostCount => _postsBox.length;

  // USER CACHE

  static const String _currentUserKey = 'current_user';

  /// Saves the current user's profile to local storage.
  Future<void> cacheCurrentUser(UserModel user) async {
    await _userBox.put(_currentUserKey, user.toJson());
  }

  /// Retrieves the cached current user, or `null` if none is stored.
  UserModel? getCachedCurrentUser() {
    final data = _userBox.get(_currentUserKey);
    if (data == null) return null;
    return UserModel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  /// Removes the current user from the cache (e.g. on logout).
  Future<void> clearCurrentUser() async {
    await _userBox.delete(_currentUserKey);
  }

  // GENERAL UTILITIES

  /// Clears both the posts and user boxes.
  Future<void> clearAll() async {
    await _postsBox.clear();
    await _userBox.clear();
  }

  /// Closes all open boxes. Call only when the app is terminating.
  Future<void> dispose() async {
    await Hive.close();
  }
}
