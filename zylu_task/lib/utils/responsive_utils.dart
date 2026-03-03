import 'package:flutter/material.dart';

class ResponsiveSizes {

  static double _base(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide;
  }

  static double _scaleFactor(BuildContext context) {
    final base = _base(context);

    if (base >= 900) return 1.25;   // Large Tablet
    if (base >= 600) return 1.15;   // Tablet
    if (base < 360) return 0.9;     // Small phone

    return 1.0; // Normal phone
  }

  static bool isTablet(BuildContext context) {
    return _base(context) >= 600;
  }

  static bool isLargeTablet(BuildContext context) {
    return _base(context) >= 900;
  }

  static bool isSmallPhone(BuildContext context) {
    return _base(context) < 360;
  }

  // ================= FONT =================
  static double getFontSize(BuildContext context, double baseSize) {
    return baseSize * _scaleFactor(context);
  }

  // ================= SPACING =================
  static double getSpacing(BuildContext context, double baseSpacing) {
    return baseSpacing * _scaleFactor(context);
  }

  // ================= PADDING =================
  static double getPadding(BuildContext context, double basePadding) {
    return basePadding * _scaleFactor(context);
  }

  // ================= BUTTON =================
  static double getButtonHeight(BuildContext context) {
    final base = _base(context);

    if (base >= 900) return 60;
    if (base >= 600) return 55;
    if (base < 360) return 48;

    return 52;
  }

  // ================= IMAGE =================
  static double getImageHeight(BuildContext context, double baseHeight) {
    return baseHeight * _scaleFactor(context);
  }

  static double getImageWidth(BuildContext context, double baseWidth) {
    return baseWidth * _scaleFactor(context);
  }

  static double getImageWidthMultiplier(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (isLargeTablet(context)) return width * 0.5;
    if (isTablet(context)) return width * 0.65;

    return width * 0.9;
  }

  // ================= ICON =================
  static double getIconSize(BuildContext context, double baseSize) {
    return baseSize * _scaleFactor(context);
  }

  static double getHeight(BuildContext context, double baseHeight) {
    return baseHeight * _scaleFactor(context);
  }
}