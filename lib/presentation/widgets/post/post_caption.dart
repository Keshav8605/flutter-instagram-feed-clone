import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/app_utils.dart';

/// Caption, like count, and time-ago section below the action buttons.
class PostCaption extends StatelessWidget {
  final String username;
  final String caption;
  final int likeCount;
  final int commentCount;
  final DateTime timestamp;
  final VoidCallback? onLikesTap;
  final VoidCallback? onCommentsTap;
  final VoidCallback? onUsernameTap;

  const PostCaption({
    super.key,
    required this.username,
    required this.caption,
    required this.likeCount,
    required this.commentCount,
    required this.timestamp,
    this.onLikesTap,
    this.onCommentsTap,
    this.onUsernameTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Like Count
          if (likeCount > 0)
            GestureDetector(
              onTap: onLikesTap,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  _formatLikes(likeCount),
                  style: AppTextStyles.likesCount,
                ),
              ),
            ),

          // Caption (username + text)
          if (caption.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: RichText(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$username ',
                      style: AppTextStyles.usernameBold,
                      recognizer: TapGestureRecognizer()
                        ..onTap = onUsernameTap,
                    ),
                    TextSpan(
                      text: caption,
                      style: AppTextStyles.bodyRegular.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // View All Comments
          if (commentCount > 0)
            GestureDetector(
              onTap: onCommentsTap,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  'View all $commentCount comments',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),

          // Time Ago
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              AppUtils.timeAgo(timestamp).toUpperCase(),
              style: AppTextStyles.timeAgo,
            ),
          ),
        ],
      ),
    );
  }

  String _formatLikes(int count) {
    if (count == 1) return '1 like';
    return '${AppUtils.formatCount(count)} likes';
  }
}
