import 'package:flutter/material.dart';
import 'package:parently_app/controllers/utills/app_colors.dart';

class AppTextStyles {
  static TextStyle simpleTextStyle() {
    return const TextStyle(
      color: AppColors.textPrimary,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontFamily: "medium",
    );
  }

  static TextStyle boldTextStyle() {
    return const TextStyle(
      fontFamily: "regular",
      color: AppColors.textPrimary,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    );
  }
}
