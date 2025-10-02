import 'package:flutter/material.dart';

class ColorsConstants {
  // Primary Colors
  static const Color primaryPurple = Color(0xFF5436F8);
  static const Color darkBlue = Color(0xFF18153F);
  static const Color lightGray = Color(0xFFAEADB5);

  // Background Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color offWhite = Color(0xFFF9F8FD);
  static const Color veryDarkGray = Color(0xFF1E1E1E);

  // Text Colors
  static const Color darkText = Color(0xFF1E1E1E);
  static const Color mediumGray = Color(0xFFACACAC);
  static const Color lightGrayText = Color(0xFFA9A9A9);

  // Accent Colors
  static const Color lightLavender = Color(0xFFD3D6FF);
  static const Color gradientStart = Color(0xFFDDE2FF);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryPurple, Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Card Colors
  static const Color cardBackground = white;
  static const Color cardShadow = Color(0x1A000000);

  // Chip Colors
  static const Color selectedChipBackground = primaryPurple;
  static const Color selectedChipText = white;
  static const Color unselectedChipBackground = white;
  static const Color unselectedChipText = primaryPurple;

  // Navigation Colors
  static const Color navSelectedBackground = primaryPurple;
  static const Color navSelectedText = white;
  static const Color navUnselectedText = mediumGray;

  // Rating Colors
  static const Color ratingBackground = primaryPurple;
  static const Color ratingText = white;

  // News Overlay Colors
  static const Color newsOverlayBackground =
      Color(0xCC000000); // 80% opacity black
  static const Color newsTitleText = white;
  static const Color newsSubtitleText = Color(0xFFE5E5E5);
  static const Color newsDateText = Color(0xFFB3B3B3);
}
