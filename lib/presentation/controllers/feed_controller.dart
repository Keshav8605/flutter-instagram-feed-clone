import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/post_model.dart';
import '../../data/repositories/post_repository.dart';

/// GetX controller that owns all reactive state for the Instagram
/// home feed — posts, loading flags, pagination, interactions.
class FeedController extends GetxController {
  final PostRepository _postRepository = PostRepository();

  // REACTIVE STATE

  final RxList<PostModel> posts = <PostModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool isPaginating = false.obs;
  final RxInt page = 1.obs;
  final RxBool hasMore = true.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;

  // Config
  static const int _pageSize = 10;
  static const int paginationThreshold = 2;

  // LIFECYCLE

  @override
  void onInit() {
    super.onInit();
    loadInitialPosts();
  }

  // DATA FETCHING

  Future<void> loadInitialPosts() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';
      page.value = 1;

      final List<PostModel> fetched = await _postRepository.fetchPosts(
        page: 1,
        limit: _pageSize,
      );

      posts.assignAll(fetched);
      hasMore.value = fetched.length >= _pageSize;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Failed to load feed. Tap to retry.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMorePosts() async {
    if (isPaginating.value || !hasMore.value) return;

    try {
      isPaginating.value = true;
      final int nextPage = page.value + 1;

      final List<PostModel> newPosts = await _postRepository.fetchPosts(
        page: nextPage,
        limit: _pageSize,
      );

      posts.addAll(newPosts);
      page.value = nextPage;
      hasMore.value = newPosts.length >= _pageSize;
    } catch (e) {
      // Non-fatal — user can scroll again to retry
    } finally {
      isPaginating.value = false;
    }
  }

  Future<void> refreshPosts() async {
    try {
      hasError.value = false;
      errorMessage.value = '';
      page.value = 1;

      final List<PostModel> fresh = await _postRepository.refreshPosts(
        limit: _pageSize,
      );

      posts.assignAll(fresh);
      hasMore.value = fresh.length >= _pageSize;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Failed to refresh feed.';
    }
  }

  // SCROLL-BASED PAGINATION TRIGGER

  bool shouldLoadMore(int index) {
    return index >= posts.length - paginationThreshold &&
        !isPaginating.value &&
        hasMore.value;
  }

  // POST INTERACTIONS

  /// Toggle like — updates isLiked and likeCount instantly.
  void toggleLike(int index) {
    if (index < 0 || index >= posts.length) return;
    final PostModel post = posts[index];
    posts[index] = post.copyWith(
      isLiked: !post.isLiked,
      likeCount: post.isLiked ? post.likeCount - 1 : post.likeCount + 1,
    );
  }

  /// Toggle bookmark — updates isSaved instantly.
  void toggleSave(int index) {
    if (index < 0 || index >= posts.length) return;
    final PostModel post = posts[index];
    final bool newState = !post.isSaved;
    posts[index] = post.copyWith(isSaved: newState);

    _showFeedSnackbar(
      newState ? 'Post saved' : 'Post unsaved',
      icon: Icons.bookmark,
    );
  }

  /// Share — shows snackbar (no real share impl in clone).
  void onShareTap(int index) {
    _showFeedSnackbar(
      'Share sheet opening…',
      icon: Icons.share_outlined,
    );
  }

  /// Comment — shows snackbar (no real comment impl in clone).
  void onCommentTap(int index) {
    _showFeedSnackbar(
      'Comments opening…',
      icon: Icons.chat_bubble_outline,
    );
  }

  // CUSTOM SNACKBAR

  void _showFeedSnackbar(String message, {IconData? icon}) {
    // Dismiss any existing snackbar first
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      '', // title (hidden)
      '',  // message (hidden — using messageText instead)
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: 12,
      backgroundColor: const Color(0xFF262626),
      animationDuration: const Duration(milliseconds: 350),
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      titleText: const SizedBox.shrink(),
      messageText: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 10),
          ],
          Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
