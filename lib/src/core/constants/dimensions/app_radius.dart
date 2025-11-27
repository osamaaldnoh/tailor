// lib/core/theme/app_radius.dart
import 'package:flutter/material.dart';
import 'design_tokens.dart';

class AppRadius {
  static const BorderRadius xxs = BorderRadius.all(
    Radius.circular(DesignTokens.radiusXS),
  );
  static const BorderRadius xs = BorderRadius.all(
    Radius.circular(DesignTokens.radiusXS),
  );
  static const BorderRadius s = BorderRadius.all(
    Radius.circular(DesignTokens.radiusS),
  );
  static const BorderRadius m = BorderRadius.all(
    Radius.circular(DesignTokens.radiusM),
  );
  static const BorderRadius l = BorderRadius.all(
    Radius.circular(DesignTokens.radiusL),
  );
  static const BorderRadius xl = BorderRadius.all(
    Radius.circular(DesignTokens.radiusXL),
  );
  static const BorderRadius pill = BorderRadius.all(
    Radius.circular(DesignTokens.radiusPill),
  );

  // Components
  static const BorderRadius button = s;
  static const BorderRadius card = l;
  static const BorderRadius input = s;
  static const BorderRadius avatar = pill;
  static const BorderRadius dialog = s;

  // Directional
  static BorderRadius top(BorderRadius radius) =>
      radius.copyWith(bottomLeft: Radius.zero, bottomRight: Radius.zero);

  static BorderRadius bottom(BorderRadius radius) =>
      radius.copyWith(topLeft: Radius.zero, topRight: Radius.zero);

  static BorderRadius left(BorderRadius radius) =>
      radius.copyWith(topRight: Radius.zero, bottomRight: Radius.zero);

  static BorderRadius right(BorderRadius radius) =>
      radius.copyWith(topLeft: Radius.zero, bottomLeft: Radius.zero);
}
