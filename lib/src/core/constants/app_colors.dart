library app_colors;

import 'package:flutter/material.dart';

class AppColorsLight {
  // Primary Colors (Deep Teal + Navy)
  static const Color primary = Color(0xFF006A6A); // Rich teal
  static const Color primaryContainer = Color(0xFF004D4D); // Darker teal
  static const Color onPrimary = Color(0xFFF0F7F7); // Soft white with teal tint

  // Backgrounds (Subtle warm grays)
  // f8f9fa
  // static const Color bgDark = Color(0xFFF6F8F8);
  static Color bgDark = Color(0xFFFFFFFF);
  // static const Color bgDark = Color(0xFFF5F7F9); // Cool gray 50
  static const Color bgColor = Color(0xFFF8F8F8);
  static const Color bgLight = Color(0xFFFCFDFD);

  static const Color iconColors = Color(0xFF455A64);
  static const Color lightIconColors = Color(0xFF667781);

  // // Backgrounds (Subtle warm grays)
  // // f8f9fa
  // static const Color bgDark = Color(0xFFF7FCFC);
  // // static const Color bgDark = Color(0xFFF5F7F9); // Cool gray 50
  // static const Color bgColor = Color(0xFFF2F3F3);
  // static const Color bgLight = Color(0xFFFCFDFD);

  // // Backgrounds (Subtle warm grays)
  // static const Color bgDark = Color(0xFFF5F7F9);
  // // static const Color bgDark = Color(0xFFF5F7F9); // Cool gray 50
  // static const Color bgColor = Color(0xFFFDFDFD);
  // static const Color bgLight = Color(0xFFFFFFFF);

  // Status Colors (Harmonized)
  //0xFFC44545
  // 4A8E5A
  static const Color error = Color(0xFFFE2121); // Muted red
  static const Color onError = Color(0xFFFDF0F0);
  static const Color success = Color(0xFF00C781); // Forest green
  static const Color warning = Color(0xFFE0A800); // Gold
  static const Color info = Color(0xFF3E7D9D); // Navy blue

  // Text Colors
  // 0xFF0C0D0D
  static const Color textPrimary = Color(0xFF455A64); // Soft black
  // 0xFF4B4E4E
  static const Color textSecondary = Color(0xFF667781);
  // // Text Colors
  // static const Color textPrimary = Color(0xFF1A1A1A); // Soft black
  // static const Color textSecondary = Color(0xFF5A5A5A);
  static const Color textDisabled = Color(0xFF9E9E9E);

  // UI Elements
  // BFBFBF
  static Color outline = Colors.grey.shade300; // Very light gray
  // static const Color outline = Color(0xFFE8E8E8);

  static const Color divider = Color(0xFFEEEEEE);

  // Effects
  static const Color shimmerBase = Color(0xFFF0F0F0);
  static const Color shimmerHighlight = Color(0xFFFAFAFA);
}

class AppColorsDark {
  // Primary Colors (Emerald + Deep Sea)
  static const Color primary = Color(0xFF00B3A8); // Vibrant teal
  static const Color primaryContainer = Color(0xFF008080);
  static const Color onPrimary = Color(0xFF001F1F);

  // Secondary Colors (Terracotta)
  static const Color secondary = Color(0xFFD18F78); // Soft copper
  static const Color secondaryContainer = Color(0xFFB76E54);
  static const Color onSecondary = Color(0xFF2A0F08);

  // Backgrounds (Deep charcoal)
  static const Color bgDark = Color(0xFF121212);
  static const Color bgColor = Color(0xFF202020);
  static const Color bgLight = Color(0xFF242424);

  // Status Colors (Dark theme optimized)
  static const Color error = Color(0xFFE57373); // Soft red
  static const Color onError = Color(0xFF2A0A0A);
  static const Color success = Color(0xFF81C784); // Soft green
  static const Color warning = Color(0xFFFFD54F); // Amber
  static const Color info = Color(0xFF64B5F6); // Sky blue

  // Text Colors
  static const Color textPrimary = Color(0xFFF0F0F0); // Soft white
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textDisabled = Color(0xFF757575);

  // UI Elements
  static const Color outline = Color(0xFF3A3A3A);
  static const Color divider = Color(0xFF2D2D2D);

  // Effects
  static const Color shimmerBase = Color(0xFF1E1E1E);
  static const Color shimmerHighlight = Color(0xFF2A2A2A);
}
