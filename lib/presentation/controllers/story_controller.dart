import 'package:get/get.dart';

import '../../data/models/story_model.dart';
import '../../data/models/user_model.dart';

/// GetX controller that manages the story tray data.
class StoryController extends GetxController {
  final RxList<StoryModel> stories = <StoryModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockStories();
  }

  void _loadMockStories() {
    final List<StoryModel> mockStories = List.generate(12, (i) {
      final int avatarId = i + 10;
      final String username = _usernames[i % _usernames.length];
      return StoryModel(
        id: 'story_$i',
        user: UserModel(
          id: 'story_user_$i',
          username: username,
          displayName: username.replaceAll('.', ' ').replaceAll('_', ' '),
          avatarUrl: 'https://i.pravatar.cc/150?img=$avatarId',
          isVerified: i < 3,
        ),
        imageUrl: 'https://picsum.photos/seed/story_$i/1080/1920',
        timestamp: DateTime.now().subtract(Duration(hours: i + 1)),
        isViewed: i > 5,
      );
    });

    stories.assignAll(mockStories);
    isLoading.value = false;
  }

  void markViewed(int index) {
    if (index < 0 || index >= stories.length) return;
    stories[index] = stories[index].copyWith(isViewed: true);
  }

  static const List<String> _usernames = [
    'travel.diaries',
    'foodie_heaven',
    'fitness.daily',
    'urban.explorer',
    'nature.lens',
    'coffee.culture',
    'style.maven',
    'art.gallery',
    'music.vibes',
    'book.worm',
    'pet.lovers',
    'sunset.chaser',
  ];
}
