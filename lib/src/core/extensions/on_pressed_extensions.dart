import 'package:flutter/material.dart';

extension OnPressed on Widget {
  Widget ripple(
    VoidCallback onPressed, {
    BorderRadiusGeometry borderRadius = const BorderRadius.all(
      Radius.circular(5),
    ),
  }) => Stack(
    children: <Widget>[
      this,
      Positioned.fill(
        child: TextButton(
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
            padding: EdgeInsets.zero, // إزالة الحشوات الداخلية
            backgroundColor: Colors.transparent, // خلفية شفافة
          ),
          onPressed: onPressed,
          child: Container(),
        ),
      ),
    ],
  );
}

extension OnTapExtension on Widget {
  Widget onTap(
    GestureTapCallback onTap, {
    BorderRadius borderRadius = BorderRadius.zero,
  }) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        children: [
          this,
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: Container(color: Colors.transparent),
            ),
          ),
        ],
      ),
    );
  }
}

extension InkWellExtension on Widget {
  Widget inkWellOnTap(
    GestureTapCallback onTap, {
    BorderRadius borderRadius = BorderRadius.zero,
  }) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          this,
          Positioned.fill(
            child: InkWell(
              onTap: onTap,
              borderRadius: borderRadius,
              splashColor: Colors.black12,
              highlightColor: Colors.black.withOpacity(0.05),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}
