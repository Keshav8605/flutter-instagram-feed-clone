import 'dart:math';

import '../models/media_item_model.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';
import '../../storage/hive_service.dart';

/// Single source of truth for feed post data.
class PostRepository {
  final HiveService _hiveService = HiveService.instance;
  final Random _random = Random();

  // fetchPosts(page, limit)
  Future<List<PostModel>> fetchPosts({
    int page = 1,
    int limit = 10,
  }) async {
    // Page 1: try cache first
    if (page == 1 && _hiveService.hasCachedPosts) {
      return _hiveService.getCachedPosts();
    }

    // Simulate network delay (1.5 seconds)
    await Future.delayed(const Duration(milliseconds: 1500));

    // Generate mock posts for the requested page
    final List<PostModel> posts = _generateMockPosts(
      page: page,
      limit: limit,
    );

    // Cache page 1 in Hive for instant next launch
    if (page == 1) {
      await _hiveService.cachePosts(posts);
    }

    return posts;
  }

  // refreshPosts()
  Future<List<PostModel>> refreshPosts({int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 1500));

    final List<PostModel> posts = _generateMockPosts(
      page: 1,
      limit: limit,
    );

    // Overwrite cache with fresh data
    await _hiveService.cachePosts(posts);

    return posts;
  }

  // MOCK DATA GENERATION

  List<PostModel> _generateMockPosts({
    required int page,
    required int limit,
  }) {
    return List.generate(limit, (index) {
      // Unique index across pages (page 1 → 0-9, page 2 → 10-19, …)
      final int globalIndex = (page - 1) * limit + index;

      final UserModel user = _mockUsers[globalIndex % _mockUsers.length];

      return PostModel(
        id: 'post_${page}_$index',
        user: user,
        caption: _mockCaptions[globalIndex % _mockCaptions.length],
        mediaItems: _generateMediaItems(globalIndex),
        likeCount: _random.nextInt(50000) + 100,
        commentCount: _random.nextInt(2000) + 5,
        isLiked: _random.nextBool(),
        isSaved: _random.nextDouble() < 0.2, // ~20 % saved
        timestamp: DateTime.now().subtract(
          Duration(
            hours: _random.nextInt(72),
            minutes: _random.nextInt(60),
          ),
        ),
        location: _random.nextDouble() < 0.4
            ? _mockLocations[globalIndex % _mockLocations.length]
            : null,
      );
    });
  }

  /// Generates 1-3 media items per post using high-quality
  /// Unsplash source URLs with unique seeds for variety.
  List<MediaItemModel> _generateMediaItems(int seed) {
    // ~30 % of posts are carousels (2-3 images)
    final int count = _random.nextDouble() < 0.3
        ? _random.nextInt(2) + 2 // 2 or 3
        : 1;

    return List.generate(count, (i) {
      final int imgSeed = seed * 10 + i;
      return MediaItemModel(
        id: 'media_${seed}_$i',
        imageUrl: _unsplashUrl(imgSeed),
        mediaType: MediaType.image,
        aspectRatio: 1.0, // square posts (Instagram default)
      );
    });
  }

  // Unsplash / Picsum URLs

  String _unsplashUrl(int seed) {
    // High-res square images — perfect for Instagram feed
    return 'https://picsum.photos/seed/$seed/1080/1080';
  }

  // Mock Users

  static const List<UserModel> _mockUsers = [
    UserModel(
      id: 'user_1',
      username: 'sarah.captures',
      displayName: 'Sarah Johnson',
      avatarUrl: 'https://i.pravatar.cc/150?img=1',
      isVerified: true,
    ),
    UserModel(
      id: 'user_2',
      username: 'alex.wanderlust',
      displayName: 'Alex Chen',
      avatarUrl: 'https://i.pravatar.cc/150?img=2',
    ),
    UserModel(
      id: 'user_3',
      username: 'mia.designs',
      displayName: 'Mia Rodriguez',
      avatarUrl: 'https://i.pravatar.cc/150?img=3',
      isVerified: true,
    ),
    UserModel(
      id: 'user_4',
      username: 'james.adventure',
      displayName: 'James Wilson',
      avatarUrl: 'https://i.pravatar.cc/150?img=4',
    ),
    UserModel(
      id: 'user_5',
      username: 'emma.foodie',
      displayName: 'Emma Thompson',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
    ),
    UserModel(
      id: 'user_6',
      username: 'noah.pixels',
      displayName: 'Noah Kim',
      avatarUrl: 'https://i.pravatar.cc/150?img=6',
      isVerified: true,
    ),
    UserModel(
      id: 'user_7',
      username: 'olivia.style',
      displayName: 'Olivia Davis',
      avatarUrl: 'https://i.pravatar.cc/150?img=7',
    ),
    UserModel(
      id: 'user_8',
      username: 'liam.captures',
      displayName: 'Liam Martinez',
      avatarUrl: 'https://i.pravatar.cc/150?img=8',
    ),
    UserModel(
      id: 'user_9',
      username: 'ava.moments',
      displayName: 'Ava Brown',
      avatarUrl: 'https://i.pravatar.cc/150?img=9',
    ),
    UserModel(
      id: 'user_10',
      username: 'ethan.studio',
      displayName: 'Ethan Taylor',
      avatarUrl: 'https://i.pravatar.cc/150?img=10',
      isVerified: true,
    ),
  ];

  // Mock Captions

  static const List<String> _mockCaptions = [
    'Golden hour never disappoints ✨🌅',
    'Lost in the beauty of this place 🌿',
    'Life is better with good friends and great adventures 🏔️',
    'Creating memories one photo at a time 📸',
    'Sunday state of mind ☀️',
    'The best things in life are the people you love 💕',
    'Adventure awaits around every corner 🗺️',
    'Chasing sunsets and dreams 🌄',
    'Good vibes only ✌️',
    'Making every moment count 🎯',
    'Photography is the story I fail to put into words 📷',
    'Exploring the unexplored 🌍',
    'Coffee first, then the world ☕',
    'Living my best life, one day at a time 🌟',
    'Find me where the wild things are 🦋',
    'Simplicity is the ultimate sophistication 🤍',
    'Into the wild 🌲',
    'Weekends are for wandering 🚶‍♂️',
    'Dream big, travel far 🌏✈️',
    'Just another magic Monday ✨',
  ];

  // Mock Locations

  static const List<String> _mockLocations = [
    'Paris, France',
    'Tokyo, Japan',
    'New York, NY',
    'Bali, Indonesia',
    'London, United Kingdom',
    'Santorini, Greece',
    'Dubai, UAE',
    'Barcelona, Spain',
    'Sydney, Australia',
    'Reykjavik, Iceland',
  ];
}
