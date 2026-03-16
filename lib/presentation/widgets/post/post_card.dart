import 'package:flutter/material.dart';

import '../../../data/models/post_model.dart';
import 'post_header.dart';
import 'post_actions.dart';
import 'post_caption.dart';
import 'post_media_carousel.dart';

/// Complete Instagram post card — the primary building block of the feed.
class PostCard extends StatefulWidget {
  final PostModel post;
  final int index;
  final ValueChanged<int>? onLikeTap;
  final ValueChanged<int>? onSaveTap;
  final ValueChanged<int>? onCommentTap;
  final ValueChanged<int>? onShareTap;
  final ValueChanged<int>? onUsernameTap;

  const PostCard({
    super.key,
    required this.post,
    required this.index,
    this.onLikeTap,
    this.onSaveTap,
    this.onCommentTap,
    this.onShareTap,
    this.onUsernameTap,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  /// Tracks whether the heart animation overlay is showing.
  bool _showHeartOverlay = false;

  @override
  Widget build(BuildContext context) {
    final PostModel post = widget.post;

    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          PostHeader(
            user: post.user,
            location: post.location,
            onUsernameTap: () => widget.onUsernameTap?.call(widget.index),
          ),

          // Media (single image or carousel)
          Stack(
            alignment: Alignment.center,
            children: [
              PostMediaCarousel(
                mediaItems: post.mediaItems,
                onDoubleTap: () {
                  if (!post.isLiked) {
                    widget.onLikeTap?.call(widget.index);
                  }
                  _triggerHeartOverlay();
                },
              ),

              // Double-tap heart overlay
              if (_showHeartOverlay)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 400),
                  builder: (context, value, child) {
                    final double scale = value < 0.5
                        ? 0.5 + value
                        : 1.0;
                    final double opacity =
                        value < 0.7 ? 1.0 : 1.0 - ((value - 0.7) / 0.3);
                    return Opacity(
                      opacity: opacity.clamp(0.0, 1.0),
                      child: Transform.scale(
                        scale: scale,
                        child: child,
                      ),
                    );
                  },
                  onEnd: () {
                    if (mounted) setState(() => _showHeartOverlay = false);
                  },
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 80,
                    shadows: [
                      Shadow(blurRadius: 20, color: Colors.black38),
                    ],
                  ),
                ),
            ],
          ),

          // Action Buttons
          PostActions(
            isLiked: post.isLiked,
            isSaved: post.isSaved,
            onLikeTap: () => widget.onLikeTap?.call(widget.index),
            onCommentTap: () => widget.onCommentTap?.call(widget.index),
            onShareTap: () => widget.onShareTap?.call(widget.index),
            onSaveTap: () => widget.onSaveTap?.call(widget.index),
          ),

          // Caption / Likes / Time
          PostCaption(
            username: post.user.username,
            caption: post.caption,
            likeCount: post.likeCount,
            commentCount: post.commentCount,
            timestamp: post.timestamp,
            onUsernameTap: () => widget.onUsernameTap?.call(widget.index),
          ),
        ],
      ),
    );
  }

  void _triggerHeartOverlay() {
    setState(() => _showHeartOverlay = true);
  }
}
