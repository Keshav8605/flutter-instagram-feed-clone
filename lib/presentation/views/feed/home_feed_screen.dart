import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../controllers/feed_controller.dart';
import '../../controllers/story_controller.dart';
import '../../widgets/feed/feed_error_widget.dart';
import '../../widgets/feed/instagram_app_bar.dart';
import '../../widgets/post/post_card.dart';
import '../../widgets/shimmer/post_shimmer.dart';
import '../../widgets/shimmer/story_shimmer.dart';
import '../../widgets/story/stories_list.dart';

/// The main Instagram Home Feed screen.
///
/// Uses [CustomScrollView] with slivers for smooth scrolling:
///  - Stories tray (horizontal)
///  - Post feed (SliverList with pagination)
///  - Bottom indicator (loader / "all caught up")
class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  late final ScrollController _scrollController;
  late final FeedController _feedController;
  late final StoryController _storyController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _feedController = Get.put(FeedController());
    _storyController = Get.put(StoryController());
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// Infinite scroll: triggers pagination when within 200px of bottom.
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final double maxScroll = _scrollController.position.maxScrollExtent;
    final double currentScroll = _scrollController.position.pixels;
    if (currentScroll >= maxScroll - 200) {
      _feedController.loadMorePosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const InstagramAppBar(),
      body: Obx(() {
        // Error state
        if (_feedController.hasError.value &&
            _feedController.posts.isEmpty) {
          return FeedErrorWidget(
            message: _feedController.errorMessage.value,
            onRetry: _feedController.loadInitialPosts,
          );
        }

        // Shimmer loading
        if (_feedController.isLoading.value) {
          return _buildShimmerLoading();
        }

        // Real feed
        return _buildFeed();
      }),
    );
  }

  Widget _buildShimmerLoading() {
    return const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          StoryShimmer(),
          PostShimmerList(count: 3),
        ],
      ),
    );
  }

  Widget _buildFeed() {
    return RefreshIndicator(
      onRefresh: _feedController.refreshPosts,
      color: AppColors.primary,
      displacement: 40,
      child: CustomScrollView(
        controller: _scrollController,
        cacheExtent: 500,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          // Stories
          SliverToBoxAdapter(
            child: Obx(() {
              if (_storyController.isLoading.value) {
                return const StoryShimmer();
              }
              return StoriesList(
                stories: _storyController.stories,
                onStoryTap: _storyController.markViewed,
              );
            }),
          ),

          // Posts
          Obx(() => SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (_feedController.shouldLoadMore(index)) {
                      _feedController.loadMorePosts();
                    }
                    final post = _feedController.posts[index];
                    return PostCard(
                      key: ValueKey(post.id),
                      post: post,
                      index: index,
                      onLikeTap: _feedController.toggleLike,
                      onSaveTap: _feedController.toggleSave,
                      onCommentTap: _feedController.onCommentTap,
                      onShareTap: _feedController.onShareTap,
                    );
                  },
                  childCount: _feedController.posts.length,
                  addAutomaticKeepAlives: false,
                  addRepaintBoundaries: false,
                ),
              )),

          // Bottom indicator
          SliverToBoxAdapter(
            child: Obx(() => _buildBottomIndicator()),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomIndicator() {
    if (_feedController.isPaginating.value) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primary,
            ),
          ),
        ),
      );
    }

    if (!_feedController.hasMore.value && _feedController.posts.isNotEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Icon(
              Icons.check_circle_outline,
              color: AppColors.iconInactive,
              size: 40,
            ),
            SizedBox(height: 8),
            Text(
              "You're all caught up",
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox(height: 16);
  }
}
