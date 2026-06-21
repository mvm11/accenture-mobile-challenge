import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand scale
  static const Color brand50 = Color(0xFFEDF2FF);
  static const Color brand100 = Color(0xFFBAC8FF);
  static const Color brand300 = Color(0xFF748FFC);
  static const Color brand500 = Color(0xFF3B5BDB);
  static const Color brand700 = Color(0xFF2F4AC5);

  // Neutral scale
  static const Color neutral0 = Color(0xFFFFFFFF);
  static const Color neutral50 = Color(0xFFF1F3F5);
  static const Color neutral100 = Color(0xFFE9ECEF);
  static const Color neutral300 = Color(0xFFDEE2E6);
  static const Color neutral500 = Color(0xFFADB5BD);
  static const Color neutral700 = Color(0xFF495057);
  static const Color neutral900 = Color(0xFF212529);

  // Semantic
  static const Color success = Color(0xFF40C057);
  static const Color error = Color(0xFFFA5252);
  static const Color warning = Color(0xFFFD7E14);

  // Category presets — 8 selectable colors for categories
  static const List<Color> categoryPresets = [
    Color(0xFFFF6B6B),
    Color(0xFFFF9F43),
    Color(0xFFFECA57),
    Color(0xFF1DD1A1),
    Color(0xFF54A0FF),
    Color(0xFF5F27CD),
    Color(0xFFFF9FF3),
    Color(0xFF576574),
  ];
}
