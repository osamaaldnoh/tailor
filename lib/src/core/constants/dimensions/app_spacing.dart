// lib/core/theme/app_spacing.dart
import 'package:flutter/material.dart';
import 'design_tokens.dart';

class AppSpacing {
  // Zero spacing
  static const EdgeInsets none = EdgeInsets.zero;

  // All sides
  static const EdgeInsets xxs = EdgeInsets.all(DesignTokens.spaceXXS);
  static const EdgeInsets xs = EdgeInsets.all(DesignTokens.spaceXS);
  static const EdgeInsets s = EdgeInsets.all(DesignTokens.spaceS);
  static const EdgeInsets m = EdgeInsets.all(DesignTokens.spaceM);
  static const EdgeInsets l = EdgeInsets.all(DesignTokens.spaceL);
  static const EdgeInsets xl = EdgeInsets.all(DesignTokens.spaceXL);
  static const EdgeInsets xxl = EdgeInsets.all(DesignTokens.spaceXXL);

  // Horizontal
  static const EdgeInsets hxxs = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceXXS,
  );
  static const EdgeInsets hxs = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceXS,
  );
  static const EdgeInsets hs = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceS,
  );
  static const EdgeInsets hm = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceM,
  );
  static const EdgeInsets hl = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceL,
  );
  static const EdgeInsets hxl = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceXL,
  );
  static const EdgeInsets hxxl = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceXXL,
  );

  // Vertical
  static const EdgeInsets vxxs = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceXXS,
  );
  static const EdgeInsets vxs = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceXS,
  );
  static const EdgeInsets vs = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceS,
  );
  static const EdgeInsets vm = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceM,
  );
  static const EdgeInsets vl = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceL,
  );
  static const EdgeInsets vxl = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceXL,
  );
  static const EdgeInsets vxxl = EdgeInsets.symmetric(
    vertical: DesignTokens.spaceXXL,
  );

  // Components
  static const EdgeInsets button = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceL,
    vertical: DesignTokens.spaceS,
  );

  static const EdgeInsets buttonSmall = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceM,
    vertical: DesignTokens.spaceXS,
  );

  static const EdgeInsets buttonIcon = EdgeInsets.all(DesignTokens.spaceS);

  static const EdgeInsets inputField = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceM,
    vertical: DesignTokens.spaceS,
  );

  static const EdgeInsets card = EdgeInsets.all(DesignTokens.spaceM);
  static const EdgeInsets cardLarge = EdgeInsets.all(DesignTokens.spaceL);

  static const EdgeInsets dialog = EdgeInsets.all(DesignTokens.spaceL);
  static const EdgeInsets dialogContent = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceL,
    vertical: DesignTokens.spaceM,
  );

  static const EdgeInsets listItem = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceM,
    vertical: DesignTokens.spaceS,
  );

  static const EdgeInsets section = EdgeInsets.symmetric(
    horizontal: DesignTokens.spaceM,
    vertical: DesignTokens.spaceXL,
  );
}
