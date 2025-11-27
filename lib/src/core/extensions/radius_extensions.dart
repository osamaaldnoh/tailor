import 'package:flutter/material.dart';
import 'package:tailoring/src/core/constants/constants.dart';

extension RadiusExtensions on num {
  Radius get circular => Radius.circular(toDouble());
  BorderRadius get radius => BorderRadius.circular(toDouble());
  BorderRadius get radiusTop =>
      BorderRadius.only(topLeft: circular, topRight: circular);
  BorderRadius get radiusBottom =>
      BorderRadius.only(bottomLeft: circular, bottomRight: circular);
  BorderRadius get radiusLeft =>
      BorderRadius.only(topLeft: circular, bottomLeft: circular);
  BorderRadius get radiusRight =>
      BorderRadius.only(topRight: circular, bottomRight: circular);
}

extension DesignRadiusExtensions on BorderRadius {
  static BorderRadius get xxs => DesignTokens.radiusXS.radius;
  static BorderRadius get xs => DesignTokens.radiusXS.radius;
  static BorderRadius get s => DesignTokens.radiusS.radius;
  static BorderRadius get m => DesignTokens.radiusM.radius;
  static BorderRadius get l => DesignTokens.radiusL.radius;
  static BorderRadius get xl => DesignTokens.radiusXL.radius;
  static BorderRadius get xxl => DesignTokens.radiusXXL.radius;
  static BorderRadius get pill =>
      BorderRadius.circular(DesignTokens.radiusPill);

  // Component specific radii
  static BorderRadius get button => m;
  static BorderRadius get card => l;
  static BorderRadius get input => s;
  static BorderRadius get avatar => pill;
  static BorderRadius get dialog => xl;
  static BorderRadius get tab => m;
}
// // lib/core/design_system/extensions/radius_extensions.dart

// import 'package:flutter/material.dart';
// import 'package:tailoring/src/core/constants/constants.dart';

// extension RadiusExtensions on num {
//   Radius get circular => Radius.circular(toDouble());
//   BorderRadius get radius => BorderRadius.circular(toDouble());
//   BorderRadius get radiusTop =>
//       BorderRadius.only(topLeft: circular, topRight: circular);
//   BorderRadius get radiusBottom =>
//       BorderRadius.only(bottomLeft: circular, bottomRight: circular);
//   BorderRadius get radiusLeft =>
//       BorderRadius.only(topLeft: circular, bottomLeft: circular);
//   BorderRadius get radiusRight =>
//       BorderRadius.only(topRight: circular, bottomRight: circular);
// }

// extension DesignRadiusExtensions on BorderRadius {
//   static BorderRadius get xxs => DesignTokens.radiusXS.radius;
//   static BorderRadius get xs => DesignTokens.radiusXS.radius;
//   static BorderRadius get s => DesignTokens.radiusS.radius;
//   static BorderRadius get m => DesignTokens.radiusM.radius;
//   static BorderRadius get l => DesignTokens.radiusL.radius;
//   static BorderRadius get xl => DesignTokens.radiusXL.radius;
//   static BorderRadius get xxl => DesignTokens.radiusXXL.radius;
//   static BorderRadius get pill =>
//       BorderRadius.circular(DesignTokens.radiusPill);

//   // Component specific radii
//   static BorderRadius get button => m;
//   static BorderRadius get card => l;
//   static BorderRadius get input => s;
//   static BorderRadius get avatar => pill;
//   static BorderRadius get dialog => xl;
//   static BorderRadius get tab => m;
// }
