import 'package:flutter/material.dart';

class AppColors {
  // Dark theme
  static final darkBg = HSLColor.fromAHSL(1, 0, 0, 0.05).toColor();
  static final darkBgLight = HSLColor.fromAHSL(1, 0, 0, 0.10).toColor();
  static final darkText = HSLColor.fromAHSL(1, 0, 0, 0.85).toColor();
  static final darkTextMuted = HSLColor.fromAHSL(1, 0, 0, 0.70).toColor();

  // Light theme
  static final lightBgDark = HSLColor.fromAHSL(1, 0, 0, 0.90).toColor();
  static final lightBgLight = HSLColor.fromAHSL(1, 0, 0, 1.00).toColor();
  static final lightText = HSLColor.fromAHSL(1, 0, 0, 0.05).toColor();
  static final lightTextMuted = HSLColor.fromAHSL(1, 0, 0, 0.40).toColor();

  // Borders
  static final lightBorder = Colors.grey.shade400;
  static final darkBorder = Colors.grey.shade800;
}
