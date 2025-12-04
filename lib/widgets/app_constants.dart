import 'package:flutter/material.dart';

class AppConstants {
  // Common Colors
  static const Color primaryPink = Color(0xFFF098B2);
  static const Color lightBackgroundColor = Color(0xFFF8F6F5);
  static const Color promoBannerGradientStart = Color(0xFFF3DCDC);
  static const Color promoBannerGradientEnd = Color(0xFFEED9D9);

  // Common Styles
  static const TextStyle appBarTitleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static const TextStyle sectionTitleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle productTitleStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: Colors.black87,
  );

  static const TextStyle productPriceStyle = TextStyle(
    color: Colors.black87,
    fontSize: 14,
  );
}