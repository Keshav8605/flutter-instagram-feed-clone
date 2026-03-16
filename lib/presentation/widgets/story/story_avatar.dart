import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// A single story avatar circle with an Instagram-style gradient border.
class StoryAvatar extends StatelessWidget {
  /// URL of the user's profile picture.
  final String imageUrl;

  /// Username displayed below the circle.
  final String username;

  /// Whether this story has already been viewed.
  final bool isViewed;

  /// Whether this is the current user's "Your Story" button.
  final bool isCurrentUser;

  /// Fires when the story circle is tapped.
  final VoidCallback? onTap;

  /// Overall diameter of the outer ring (including border).
  final double size;

  const StoryAvatar({
    super.key,
    required this.imageUrl,
    required this.username,
    this.isViewed = false,
    this.isCurrentUser = false,
    this.onTap,
    this.size = AppConstants.storyCircleSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 76,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildAvatarWithRing(context),
            const SizedBox(height: 4),
            Text(
              isCurrentUser ? 'Your story' : username,
              style: AppTextStyles.storyLabel,
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the avatar with the surrounding gradient or grey ring.
  ///
  /// Structure (from outermost to innermost):
  ///  1. Gradient container  — the colourful ring
  ///  2. White padding       — 2 px gap separating ring from photo
  ///  3. ClipOval + image    — the actual profile picture
  Widget _buildAvatarWithRing(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color gapColor = isDark ? AppColors.backgroundDark : Colors.white;

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Outer gradient ring
        Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(AppConstants.storyBorderWidth),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isViewed
                ? null
                : const SweepGradient(
                    colors: [
                      Color(0xFFFBAA47), // Yellow-orange
                      Color(0xFFD91A46), // Red
                      Color(0xFFA60F93), // Magenta
                      Color(0xFFFBAA47), // Close the loop
                    ],
                    stops: [0.0, 0.33, 0.66, 1.0],
                  ),
            border: isViewed
                ? Border.all(color: AppColors.border, width: 1.5)
                : null,
          ),
          // White gap
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: gapColor,
            ),
            // Avatar image
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.shimmerBase,
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.shimmerBase,
                  child: const Icon(
                    Icons.person,
                    color: AppColors.iconInactive,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        ),

        // "+" badge for current user
        if (isCurrentUser)
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: gapColor, width: 2),
            ),
            child: const Icon(
              Icons.add,
              color: Colors.white,
              size: 14,
            ),
          ),
      ],
    );
  }
}
