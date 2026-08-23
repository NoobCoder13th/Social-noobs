import 'package:flutter/material.dart';
import 'package:social_noobs/themes/app_colors.dart';

extension AppThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  Color get mainBg => theme.brightness == Brightness.dark
      ? AppColors.darkBg
      : AppColors.lightBgLight;

  Color get seconBg => theme.brightness == Brightness.dark
      ? AppColors.darkBgLight
      : AppColors.lightBgDark;

  Color get textColor => theme.brightness == Brightness.dark
      ? AppColors.darkText
      : AppColors.lightText;

  Color get textMuted => theme.brightness == Brightness.dark
      ? AppColors.darkTextMuted
      : AppColors.lightTextMuted;

  Color get border => theme.brightness == Brightness.dark
      ? AppColors.darkBorder
      : AppColors.lightBorder;
}
