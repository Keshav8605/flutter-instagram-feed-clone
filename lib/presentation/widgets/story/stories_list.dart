import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/story_model.dart';
import 'story_avatar.dart';

/// Horizontal scrollable stories tray.
class StoriesList extends StatelessWidget {
  /// The list of story data to display.
  final List<StoryModel> stories;

  /// Called when any story circle is tapped.
  final ValueChanged<int>? onStoryTap;

  const StoriesList({
    super.key,
    required this.stories,
    this.onStoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 106,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        physics: const BouncingScrollPhysics(),
        // +1 for the "Your Story" item at index 0
        itemCount: stories.length + 1,
        itemBuilder: (context, index) {
          // Index 0 -> "Your Story"
          if (index == 0) {
            return StoryAvatar(
              imageUrl: 'https://i.pravatar.cc/150?img=0',
              username: 'Your story',
              isCurrentUser: true,
              isViewed: true, // No gradient ring on your own story
              onTap: () {
                // TODO: Open camera or story creation
              },
            );
          }

          // Index 1+ -> real stories
          final StoryModel story = stories[index - 1];
          return StoryAvatar(
            imageUrl: story.user.avatarUrl,
            username: story.user.username,
            isViewed: story.isViewed,
            onTap: () => onStoryTap?.call(index - 1),
          );
        },
      ),
    );
  }
}
