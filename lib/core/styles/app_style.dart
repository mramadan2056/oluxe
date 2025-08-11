import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/styles/text_styles.dart';

import '../constants/app_colors.dart';

class AppStyles {
  /// Get font family based on current language
  static String? _getFontFamily() {
     return 'Zain'  ; // Use system default for English
  }

  /// Main Application Theme
  static ThemeData get appTheme {
    final fontFamily = _getFontFamily();
    
    return ThemeData(
      scaffoldBackgroundColor: AppColors.whiteColorWithOpacity,
      
      // Global font family configuration - this applies to ALL TextStyle instances
      fontFamily: fontFamily,
      
      // Global text theme with dynamic font family
      textTheme: TextTheme(
        displayLarge: TextStyle(fontFamily: fontFamily),
        displayMedium: TextStyle(fontFamily: fontFamily),
        displaySmall: TextStyle(fontFamily: fontFamily),
        headlineLarge: TextStyle(fontFamily: fontFamily),
        headlineMedium: TextStyle(fontFamily: fontFamily),
        headlineSmall: TextStyle(fontFamily: fontFamily),
        titleLarge: TextStyle(fontFamily: fontFamily),
        titleMedium: TextStyle(fontFamily: fontFamily),
        titleSmall: TextStyle(fontFamily: fontFamily),
        bodyLarge: TextStyle(fontFamily: fontFamily),
        bodyMedium: TextStyle(fontFamily: fontFamily),
        bodySmall: TextStyle(fontFamily: fontFamily),
        labelLarge: TextStyle(fontFamily: fontFamily),
        labelMedium: TextStyle(fontFamily: fontFamily),
        labelSmall: TextStyle(fontFamily: fontFamily),
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.whiteColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        hintStyle: AppTextStyle.styleSize16Weight700.copyWith(color: AppColors.goldColor),
        border: _defaultOutlineInputBorder,
        enabledBorder: _enabledOutlineInputBorder,
        focusedBorder: _focusedOutlineInputBorder,
        errorBorder: _errorOutlineInputBorder,
        disabledBorder: _disabledOutlineInputBorder,
        focusedErrorBorder: _focusedErrorOutlineInputBorder,
      ),
      appBarTheme: AppBarTheme(
          centerTitle: true,
          color: AppColors.blackColor1,
          iconTheme: const IconThemeData(color: AppColors.whiteColor) ,
          titleTextStyle: TextStyle(
            fontSize: 20.sp, 
            fontWeight: FontWeight.w700, 
            color: AppColors.whiteColorWithOpacity,
            fontFamily: fontFamily, // إضافة الفونت هنا
          ),
          scrolledUnderElevation: 0),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.goldColor,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: AppColors.goldColor,
        unselectedItemColor: Colors.white,
        unselectedLabelStyle: AppTextStyle.styleSize12Weight400.copyWith(
          color: AppColors.whiteColor,
          fontFamily: fontFamily, // إضافة الفونت هنا
        ),
        selectedLabelStyle: AppTextStyle.styleSize12Weight400.copyWith(
          color: AppColors.goldColor,
          fontFamily: fontFamily, // إضافة الفونت هنا
        ),
      ),
    );
  }

  static final OutlineInputBorder _defaultOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.goldColor, width: 1.w),
    borderRadius: BorderRadius.circular(6.r),
  );

  static final OutlineInputBorder _enabledOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.goldColor, width: 1.w),
    borderRadius: BorderRadius.circular(6.r),
  );

  static final OutlineInputBorder _focusedOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.goldColor, width: 2.w),
    borderRadius: BorderRadius.circular(6.r),
  );

  static final OutlineInputBorder _errorOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.errorColor, width: 1.w),
    borderRadius: BorderRadius.circular(6.r),
  );

  static final OutlineInputBorder _disabledOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.greyTextColor, width: 1.w),
    borderRadius: BorderRadius.circular(6.r),
  );

  static final OutlineInputBorder _focusedErrorOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.errorColor, width: 2.w),
    borderRadius: BorderRadius.circular(6.r),
  );

  static SliverGridDelegateWithFixedCrossAxisCount sliverGridDelegateWithFixedCrossAxisCount =
      const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.57);
}
