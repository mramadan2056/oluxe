import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import 'price_display_widget.dart';

class DiscountBadgeWidget extends StatelessWidget {
  final double discountPercentage;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;

  const DiscountBadgeWidget({
    super.key,
    required this.discountPercentage,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
  });

  // Get font family based on language
  static String? _getFontFamily() {
    final isArabic = Get.locale?.languageCode == 'ar';
    return isArabic ? 'Zain' : null; // Use system default for English
  }

  @override
  Widget build(BuildContext context) {
    if (discountPercentage <= 0) return const SizedBox.shrink();
    
    return Container(
      width: width ?? 60.w,
      height: height ?? 24.h,
      decoration: BoxDecoration(
        color: const Color(0xFFAE1E25),
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '-${discountPercentage.toStringAsFixed(0)}%',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            fontFamily: _getFontFamily(),
          ),
        ),
      ),
    );
  }
}

// Widget لعرض الخصم مع السعر
class PriceWithDiscountWidget extends StatelessWidget {
  final double originalPrice;
  final double discountedPrice;
  final double? width;
  final double? height;

  const PriceWithDiscountWidget({
    super.key,
    required this.originalPrice,
    required this.discountedPrice,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final discountPercentage = ((originalPrice - discountedPrice) / originalPrice) * 100;
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Price Display
        Container(
          padding: EdgeInsets.symmetric(vertical: 2.h), // Reduced padding for consistency
          child: PriceDisplayWidget(
            originalPrice: originalPrice,
            discountedPrice: discountedPrice,
            showDiscount: true,
            width: (width ?? 150.w) - 50.w,
          ),
        ),
        
        SizedBox(width: 8.w),
        
        // Discount Badge
        DiscountBadgeWidget(
          discountPercentage: discountPercentage,
          width: 40.w,
          height: 18.h,
        ),
      ],
    );
  }
}

// مثال على الاستخدام
class DiscountExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Badge فقط
        DiscountBadgeWidget(
          discountPercentage: 25,
        ),
        
        SizedBox(height: 20.h),
        
        // سعر مع خصم
        PriceWithDiscountWidget(
          originalPrice: 125,
          discountedPrice: 100,
        ),
        
        SizedBox(height: 20.h),
        
        // Badge مخصص
        DiscountBadgeWidget(
          discountPercentage: 30,
          backgroundColor: AppColors.goldColor,
          textColor: Colors.white,
          fontSize: 12.sp,
          width: 50.w,
          height: 25.h,
        ),
      ],
    );
  }
} 