import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// General-purpose utility helpers used across the application.
abstract class AppUtils {
  /// Converts a [DateTime] to a human-readable "time ago" string
  /// (e.g., "2m", "5h", "3d").
  static String timeAgo(DateTime dateTime) {
    final Duration diff = DateTime.now().difference(dateTime);

    if (diff.inSeconds < 60) return '${diff.inSeconds}s';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    if (diff.inDays < 30) return '${diff.inDays ~/ 7}w';
    return '${diff.inDays ~/ 30}mo';
  }

  /// Formats a large number into a shortened string
  /// (e.g., 1200 → "1.2K", 1500000 → "1.5M").
  static String formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  /// Shows a styled GetX snackbar.
  static void showSnackbar({
    required String title,
    required String message,
    Color backgroundColor = Colors.black87,
  }) {
    if (Get.isSnackbarOpen) return;
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    );
  }

  /// Removes focus from the current text field.
  static void unfocus() {
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
