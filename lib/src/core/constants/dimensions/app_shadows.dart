// lib/core/theme/app_shadows.dart
import 'package:flutter/material.dart';

class AppShadows {
  static List<BoxShadow> none = [];

  static List<BoxShadow> low = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      offset: const Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  static List<BoxShadow> medium = [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      offset: const Offset(0, 2),
      blurRadius: 6,
      spreadRadius: -1,
    ),
  ];

  static List<BoxShadow> high = [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: -2,
    ),
  ];

  // Components
  static List<BoxShadow> card = low;
  static List<BoxShadow> cardHover = medium;
  static List<BoxShadow> dialog = high;
  static List<BoxShadow> button = low;
  static List<BoxShadow> buttonHover = medium;
  static List<BoxShadow> appBar = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      offset: const Offset(0, 1),
      blurRadius: 3,
      spreadRadius: 0,
    ),
  ];

  // Inner shadows
  static List<BoxShadow> inner = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      offset: const Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
      // inset: true,
    ),
  ];
}
