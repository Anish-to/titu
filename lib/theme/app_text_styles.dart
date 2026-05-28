import 'package:flutter/material.dart';

class AppTextStyles {
  static const String fontFamily = 'Roboto'; // Consider using 'Inter' or 'Plus Jakarta Sans' if available in pubspec
  
  static const TextStyle display = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w900,
    fontFamily: fontFamily,
    letterSpacing: -1.0,
    height: 1.1,
  );
  
  static const TextStyle heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    fontFamily: fontFamily,
    letterSpacing: -0.5,
    height: 1.2,
  );
  
  static const TextStyle subheading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    letterSpacing: 0,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    letterSpacing: 0.2,
    height: 1.5,
  );
  
  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    letterSpacing: 0.1,
    height: 1.4,
  );
  
  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    letterSpacing: 0.5,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    letterSpacing: 0.3,
  );
}
