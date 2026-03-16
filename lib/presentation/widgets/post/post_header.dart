import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/user_model.dart';

/// Post header row — avatar, username, verified badge, location, and menu.
class PostHeader extends StatelessWidget {
  final UserModel user;
  final String? location;
  final VoidCallback? onMenuTap;
  final VoidCallback? onUsernameTap;

  const PostHeader({
    super.key,
    required this.user,
    this.location,
    this.onMenuTap,
    this.onUsernameTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          // Avatar
          GestureDetector(
            onTap: onUsernameTap,
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: user.avatarUrl,
                width: AppConstants.postAvatarSize,
                height: AppConstants.postAvatarSize,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: AppConstants.postAvatarSize,
                  height: AppConstants.postAvatarSize,
                  color: AppColors.shimmerBase,
                ),
                errorWidget: (context, url, error) => Container(
                  width: AppConstants.postAvatarSize,
                  height: AppConstants.postAvatarSize,
                  color: AppColors.shimmerBase,
                  child: const Icon(Icons.person, size: 18),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Username + Location column
          Expanded(
            child: GestureDetector(
              onTap: onUsernameTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Username row with optional verified badge
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          user.username,
                          style: AppTextStyles.usernameBold,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (user.isVerified) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.verified,
                          color: AppColors.primary,
                          size: 14,
                        ),
                      ],
                    ],
                  ),
                  // Optional location
                  if (location != null && location!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Text(
                        location!,
                        style: AppTextStyles.caption.copyWith(fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Three-dot menu
          GestureDetector(
            onTap: onMenuTap,
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(
                Icons.more_horiz,
                color: AppColors.iconActive,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
