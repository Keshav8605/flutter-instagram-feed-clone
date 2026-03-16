import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/media_item_model.dart';
import 'post_zoom_overlay.dart';

/// Instagram-style horizontally-scrollable media carousel.
class PostMediaCarousel extends StatefulWidget {
  /// List of media items to display.
  final List<MediaItemModel> mediaItems;

  /// Called when user double-taps an image (like gesture).
  final VoidCallback? onDoubleTap;

  /// Aspect ratio of the carousel container (width / height).
  /// Defaults to 1.0 (square, Instagram standard).
  final double aspectRatio;

  const PostMediaCarousel({
    super.key,
    required this.mediaItems,
    this.onDoubleTap,
    this.aspectRatio = 1.0,
  });

  @override
  State<PostMediaCarousel> createState() => _PostMediaCarouselState();
}

class _PostMediaCarouselState extends State<PostMediaCarousel> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get _isCarousel => widget.mediaItems.length > 1;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = width / widget.aspectRatio;

    return GestureDetector(
      onDoubleTap: widget.onDoubleTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // PageView (images)
          SizedBox(
            width: width,
            height: height,
            child: _isCarousel
                ? PageView.builder(
                    controller: _pageController,
                    itemCount: widget.mediaItems.length,
                    physics: const ClampingScrollPhysics(),
                    onPageChanged: (page) {
                      setState(() => _currentPage = page);
                    },
                    itemBuilder: (context, index) {
                      return PostZoomOverlay(
                        child: _buildImage(
                          widget.mediaItems[index].imageUrl,
                          width,
                          height,
                        ),
                      );
                    },
                  )
                : PostZoomOverlay(
                    child: _buildImage(
                      widget.mediaItems.first.imageUrl,
                      width,
                      height,
                    ),
                  ),
          ),

          // Counter badge
          if (_isCarousel)
            Positioned(
              top: 12,
              right: 14,
              child: _buildCounterBadge(),
            ),

          // Dot indicator
          if (_isCarousel)
            Positioned(
              bottom: 12,
              child: _buildDotIndicator(),
            ),
        ],
      ),
    );
  }

  // Single image

  Widget _buildImage(String imageUrl, double width, double height) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      memCacheWidth: (width * 2).toInt(), // retina
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        color: AppColors.shimmerBase,
      ),
      errorWidget: (context, url, error) => Container(
        width: width,
        height: height,
        color: AppColors.shimmerBase,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.broken_image_outlined, size: 40, color: AppColors.iconInactive),
            SizedBox(height: 8),
            Text(
              'Could not load image',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // Dot indicator
  //
  // Each dot is an [AnimatedContainer] — the active dot is larger and
  // coloured with the brand blue; inactive dots are semi-transparent white.

  Widget _buildDotIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.mediaItems.length, (index) {
        final bool isActive = index == _currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 2.5),
          width: isActive ? 7 : 5,
          height: isActive ? 7 : 5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? AppColors.primary
                : Colors.white.withValues(alpha: 0.5),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }

  // Counter badge (e.g. "1/3")

  Widget _buildCounterBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '${_currentPage + 1}/${widget.mediaItems.length}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
