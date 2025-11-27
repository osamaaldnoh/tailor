// lib/core/design_system/extensions/edge_insets_extensions.dart

import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/dimensions/design_tokens.dart';

extension EdgeInsetsExtensions on num {
  EdgeInsets get p => EdgeInsets.all(toDouble());
  EdgeInsets get px => EdgeInsets.symmetric(horizontal: toDouble());
  EdgeInsets get py => EdgeInsets.symmetric(vertical: toDouble());
  EdgeInsets get pt => EdgeInsets.only(top: toDouble());
  EdgeInsets get pb => EdgeInsets.only(bottom: toDouble());
  EdgeInsets get pl => EdgeInsets.only(left: toDouble());
  EdgeInsets get pr => EdgeInsets.only(right: toDouble());

  EdgeInsets get pxy =>
      EdgeInsets.symmetric(horizontal: toDouble(), vertical: toDouble());

  EdgeInsets get ptb => EdgeInsets.only(top: toDouble(), bottom: toDouble());

  EdgeInsets get plr => EdgeInsets.only(left: toDouble(), right: toDouble());

  EdgeInsets get custom => EdgeInsets.only(
    top: toDouble(),
    bottom: toDouble(),
    left: toDouble(),
    right: toDouble(),
  );
}

extension DesignEdgeInsetsExtensions on EdgeInsets {
  static EdgeInsets get zero => EdgeInsets.zero;

  static EdgeInsets get xxs => DesignTokens.spaceXXS.p;
  static EdgeInsets get xs => DesignTokens.spaceXS.p;
  static EdgeInsets get s => DesignTokens.spaceS.p;
  static EdgeInsets get m => DesignTokens.spaceM.p;
  static EdgeInsets get l => DesignTokens.spaceL.p;
  static EdgeInsets get xl => DesignTokens.spaceXL.p;

  static EdgeInsets get hxxs => DesignTokens.spaceXXS.px;
  static EdgeInsets get hxs => DesignTokens.spaceXS.px;
  static EdgeInsets get hs => DesignTokens.spaceS.px;
  static EdgeInsets get hm => DesignTokens.spaceM.px;
  static EdgeInsets get hl => DesignTokens.spaceL.px;

  static EdgeInsets get vxxs => DesignTokens.spaceXXS.py;
  static EdgeInsets get vxs => DesignTokens.spaceXS.py;
  static EdgeInsets get vs => DesignTokens.spaceS.py;
  static EdgeInsets get vm => DesignTokens.spaceM.py;
  static EdgeInsets get vl => DesignTokens.spaceL.py;

  // Component specific paddings
  static EdgeInsets get button =>
      DesignTokens.spaceM.pxy + DesignTokens.spaceS.py;
  static EdgeInsets get buttonSmall =>
      DesignTokens.spaceS.pxy + DesignTokens.spaceXS.py;
  static EdgeInsets get buttonIcon => EdgeInsets.all(DesignTokens.spaceS);
  static EdgeInsets get inputField => DesignTokens.spaceM.p;
  static EdgeInsets get card => DesignTokens.spaceM.p;
  static EdgeInsets get cardLarge => DesignTokens.spaceL.p;
  static EdgeInsets get dialog => DesignTokens.spaceL.p;
  static EdgeInsets get listItem =>
      DesignTokens.spaceM.px + DesignTokens.spaceS.py;
}
