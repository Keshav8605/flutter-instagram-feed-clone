import 'package:flutter/material.dart';

/// Instagram-inspired color palette.
///
/// Contains all color tokens used throughout the app to ensure
/// visual consistency and easy theme switching.
abstract class AppColors {
  // Primary / Brand
  static const Color primary = Color(0xFF0095F6);
  static const Color primaryDark = Color(0xFF0078D4);

  // Background
  static const Color background = Colors.white;
  static const Color backgroundDark = Color(0xFF000000);
  static const Color scaffold = Color(0xFFFAFAFA);

  // Surface
  static const Color surface = Colors.white;
  static const Color surfaceDark = Color(0xFF121212);
  static const Color card = Colors.white;

  // Text
  static const Color textPrimary = Color(0xFF262626);
  static const Color textSecondary = Color(0xFF8E8E8E);
  static const Color textLink = Color(0xFF00376B);

  // Borders & Dividers
  static const Color border = Color(0xFFDBDBDB);
  static const Color divider = Color(0xFFEFEFEF);

  // Icons
  static const Color iconActive = Color(0xFF262626);
  static const Color iconInactive = Color(0xFF8E8E8E);

  // Story Gradient
  static const List<Color> storyGradient = [
    Color(0xFFFBAA47),
    Color(0xFFD91A46),
    Color(0xFFA60F93),
  ];

  // Like Heart
  static const Color likeRed = Color(0xFFED4956);

  // Misc
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color error = Color(0xFFED4956);
  static const Color success = Color(0xFF58C322);
}
