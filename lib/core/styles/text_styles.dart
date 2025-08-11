import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

class AppTextStyle {
  static const String _appFontFamily = 'Zain';

  static const Color _defaultTextColor = AppColors.textColor;
  
  // Get font family based on current language
  static String? _getFontFamily() {
    
    return _appFontFamily  ; // Use system default for English
  }

  // Global helper to apply font family to any TextStyle
  static TextStyle applyFontFamily(TextStyle style) {
    return style.copyWith(fontFamily: _getFontFamily());
  }

  // Helper method to create TextStyle with dynamic font family
  static TextStyle createStyle({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? _defaultTextColor,
      height: height,
      decoration: decoration,
      fontFamily: _getFontFamily(),
    );
  }

  static TextStyle styleSize10Weight400 =
      TextStyle(fontSize: 10.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize13Weight500 =
      TextStyle(fontWeight: FontWeight.w500, fontSize: 13.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize13Weight600 =
      TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize32Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 32.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize30Weight800 =
      TextStyle(fontWeight: FontWeight.w800, fontSize: 30.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize15Weight400 =
      TextStyle(fontWeight: FontWeight.w400, fontSize: 15.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize12Weight400 =
      TextStyle(fontSize: 12.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize18Weight700 = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    color: _defaultTextColor,
    fontFamily: _getFontFamily(),
  );
  static TextStyle styleSize12Weight700 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    color: _defaultTextColor,
    fontFamily: _getFontFamily(),
  );
  static TextStyle styleSize11Weight400 =
      TextStyle(fontSize: 11.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize14Weight400 =
      TextStyle(fontSize: 14.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize14Weight600 =
      TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize14Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 14.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize14Weight300 =
      TextStyle(fontWeight: FontWeight.w300, fontSize: 14.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize16Weight400 =
      TextStyle(fontSize: 16.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize16Weight600 = TextStyle(
      fontWeight: FontWeight.w600, fontSize: 16.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize15Weight700 = TextStyle(
      fontWeight: FontWeight.w700, fontSize: 15.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize35Weight600 = TextStyle(
      fontWeight: FontWeight.w600, fontSize: 35.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize38Weight800 = TextStyle(
      fontWeight: FontWeight.w800, fontSize: 38.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize15Weight600 = TextStyle(
      fontWeight: FontWeight.w600, fontSize: 15.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize16Weight500 = TextStyle(
      fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize16Weight700 = TextStyle(
      fontWeight: FontWeight.w700, fontSize: 16.sp, color: AppColors.goldColor, fontFamily: _getFontFamily());
  static TextStyle styleSize17Weight400 =
      TextStyle(fontSize: 17.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize18Weight400 =
      TextStyle(fontSize: 18.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize18Weight600 =
      TextStyle(fontWeight: FontWeight.w600, fontSize: 18.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize20Weight400 =
      TextStyle(fontSize: 20.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize22Weight400 =
      TextStyle(fontSize: 22.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize24Weight400 =
      TextStyle(fontSize: 24.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize24Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 24.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize17Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 17.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize20Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 20.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize22Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 22.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize25Weight700 =
      TextStyle(fontWeight: FontWeight.w700, fontSize: 25.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize28Weight800 =
      TextStyle(fontWeight: FontWeight.w800, fontSize: 28.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize18Weight800 =
      TextStyle(fontWeight: FontWeight.w800, fontSize: 18.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
  static TextStyle styleSize20Weight800 =
      TextStyle(fontWeight: FontWeight.w800, fontSize: 20.sp, color: _defaultTextColor, fontFamily: _getFontFamily());
}

// Extension to automatically apply font family to any TextStyle
extension TextStyleExtension on TextStyle {
  TextStyle get withAppFont {
    return AppTextStyle.applyFontFamily(this);
  }
}
