import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';

/// Like / Comment / Share / Save action buttons row.
class PostActions extends StatelessWidget {
  final bool isLiked;
  final bool isSaved;
  final VoidCallback? onLikeTap;
  final VoidCallback? onCommentTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onSaveTap;

  const PostActions({
    super.key,
    required this.isLiked,
    required this.isSaved,
    this.onLikeTap,
    this.onCommentTap,
    this.onShareTap,
    this.onSaveTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          // Like Button
          _ActionButton(
            onTap: onLikeTap,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Icon(
                isLiked ? Icons.favorite : Icons.favorite_border,
                key: ValueKey<bool>(isLiked),
                color: isLiked ? AppColors.likeRed : AppColors.iconActive,
                size: 26,
              ),
            ),
          ),

          // Comment Button
          _ActionButton(
            onTap: onCommentTap,
            child: SvgPicture.asset(
              'assets/icons/ic_comment.svg',
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.iconActive,
                BlendMode.srcIn,
              ),
            ),
          ),

          // Share Button
          _ActionButton(
            onTap: onShareTap,
            child: SvgPicture.asset(
              'assets/icons/ic_share.svg',
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.iconActive,
                BlendMode.srcIn,
              ),
            ),
          ),

          const Spacer(),

          // Save / Bookmark Button
          _ActionButton(
            onTap: onSaveTap,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Icon(
                isSaved ? Icons.bookmark : Icons.bookmark_border,
                key: ValueKey<bool>(isSaved),
                color: AppColors.iconActive,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Thin wrapper around an icon to provide consistent tap area and padding.
class _ActionButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: child,
      ),
    );
  }
}
