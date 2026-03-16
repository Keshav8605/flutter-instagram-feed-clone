import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';

/// The globally reusable top navigation bar for the feed.
class InstagramAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InstagramAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the current brightness to tint SVGs dynamically (black in light mode, white in dark mode)
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color iconColor = isDark ? Colors.white : AppColors.iconActive;

    return AppBar(
      titleSpacing: 16, // Instagram's exact left padding for the logo
      elevation: 0,     // Flat look
      centerTitle: false,
      title: SvgPicture.asset(
        'assets/icons/instagram_logo.svg',
        height: 36, // Instagram text logo height
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      ),
      actions: [
        // Notifications (Heart)
        IconButton(
          onPressed: () {
            // TODO: Route to notifications
          },
          icon: SvgPicture.asset(
            'assets/icons/ic_heart.svg',
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
          splashRadius: 24,
        ),
        const SizedBox(width: 4), // Spacing between action icons

        // Direct Messages
        IconButton(
          onPressed: () {
            // TODO: Route to DMs
          },
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              SvgPicture.asset(
                'assets/icons/ic_messenger.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
              // Unread Badge (Simulated)
              Positioned(
                right: -2,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
          splashRadius: 24,
        ),
        const SizedBox(width: 8), // Right padding
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); // 56.0
}
