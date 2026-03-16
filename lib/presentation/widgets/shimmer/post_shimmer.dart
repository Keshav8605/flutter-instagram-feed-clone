import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/app_colors.dart';

/// Shimmer placeholder that mirrors a single Instagram post layout.
class PostShimmer extends StatelessWidget {
  const PostShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      period: const Duration(milliseconds: 1200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                // Avatar circle
                const _ShimmerBox(
                  width: 34,
                  height: 34,
                  shape: BoxShape.circle,
                ),
                const SizedBox(width: 10),
                // Username + location
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _ShimmerBox(width: 120, height: 10, borderRadius: 4),
                    SizedBox(height: 6),
                    _ShimmerBox(width: 80, height: 8, borderRadius: 4),
                  ],
                ),
                const Spacer(),
                // Three-dot menu
                const _ShimmerBox(width: 16, height: 4, borderRadius: 2),
              ],
            ),
          ),

          // Image Placeholder
          const _ShimmerBox(
            width: double.infinity,
            height: 375,
            borderRadius: 0,
          ),

          // Action Buttons Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: const [
                _ShimmerBox(width: 24, height: 24, borderRadius: 4),
                SizedBox(width: 14),
                _ShimmerBox(width: 24, height: 24, borderRadius: 4),
                SizedBox(width: 14),
                _ShimmerBox(width: 24, height: 24, borderRadius: 4),
                Spacer(),
                _ShimmerBox(width: 24, height: 24, borderRadius: 4),
              ],
            ),
          ),

          // Likes Count
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: _ShimmerBox(width: 100, height: 10, borderRadius: 4),
          ),
          const SizedBox(height: 8),

          // Caption Lines
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: _ShimmerBox(width: 260, height: 10, borderRadius: 4),
          ),
          const SizedBox(height: 6),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: _ShimmerBox(width: 180, height: 10, borderRadius: 4),
          ),
          const SizedBox(height: 8),

          // Time Ago
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: _ShimmerBox(width: 60, height: 8, borderRadius: 4),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Renders a vertical list of [count] post shimmer skeletons.
///
/// Usage:
/// ```dart
/// if (controller.isLoading.value) PostShimmerList();
/// ```
class PostShimmerList extends StatelessWidget {
  final int count;

  const PostShimmerList({super.key, this.count = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: count,
      itemBuilder: (context, index) => const PostShimmer(),
    );
  }
}



class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;
  final BoxShape shape;

  const _ShimmerBox({
    required this.width,
    required this.height,
    this.borderRadius = 0,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? BorderRadius.circular(borderRadius)
            : null,
      ),
    );
  }
}
