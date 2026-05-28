import 'package:flutter/material.dart';

class AppColors {
  // Core Premium Palette
  static const Color primary = Color(0xFF030213);
  static const Color primaryDark = Color(0xFF010108);
  static const Color secondary = Color(0xFF6366F1); // Indigo
  static const Color accent = Color(0xFF00D4FF); // Electric Cyan
  static const Color cyan = Color(0xFF00D4FF);   // Alias for compatibility
  static const Color surface = Color(0xFFF8FAFC);
  static const Color background = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFFFFFFF); 
  
  // Gradients
  static const List<Color> primaryGradient = [Color(0xFF030213), Color(0xFF1E1B4B)];
  static const List<Color> accentGradient = [Color(0xFF00D4FF), Color(0xFF6366F1)];
  static const List<Color> surfaceGradient = [Color(0xFFF1F5F9), Color(0xFFFFFFFF)];
  static const List<Color> darkGradient = [Color(0xFF030213), Color(0xFF0F172A)];

  // Neutrals
  static const Color muted = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);

  // Glassmorphism & Effects
  static const Color glassWhite = Color.fromRGBO(255, 255, 255, 0.1);
  static const Color glassBorder = Color.fromRGBO(255, 255, 255, 0.2);
  static const Color focusGlow = Color.fromRGBO(0, 212, 255, 0.3);
}
