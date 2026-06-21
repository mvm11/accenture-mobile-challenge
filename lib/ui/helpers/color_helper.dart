import 'package:flutter/material.dart';
import '../design_system/tokens/app_colors.dart';

abstract final class ColorHelper {
  static Color fromHex(String hex) {
    final clean = hex.replaceFirst('#', '');
    final full = clean.length == 6 ? 'FF$clean' : clean;
    return Color(int.parse(full, radix: 16));
  }

  static String toHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
  }

  static Color presetAt(int index) {
    return AppColors.categoryPresets[index % AppColors.categoryPresets.length];
  }
}
