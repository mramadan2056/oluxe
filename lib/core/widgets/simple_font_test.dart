import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'price_display_widget.dart';

class SimpleFontTestPage extends StatelessWidget {
  const SimpleFontTestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentLocale = Get.locale;
    final isArabic = currentLocale?.languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Font Test'),
        backgroundColor: const Color(0xFF0B1213),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Language Info
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Language: ${isArabic ? 'Arabic' : 'English'}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191D23),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Font: ${isArabic ? 'Zain' : 'System Default'}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Price Tests
            Text(
              'Price Display Tests',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF191D23),
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Test 1: Single Price
            _buildTestCard(
              'Single Price',
              PriceDisplayWidget(
                originalPrice: 100,
                width: 320.w,
              ),
            ),
            
            SizedBox(height: 12.h),
            
            // Test 2: Discount Price
            _buildTestCard(
              'Discount Price',
              PriceDisplayWidget(
                originalPrice: 100,
                discountedPrice: 125,
                showDiscount: true,
                width: 320.w,
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Switch Language Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (isArabic) {
                    Get.updateLocale(const Locale('en', 'US'));
                  } else {
                    Get.updateLocale(const Locale('ar', 'SA'));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFAE1E25),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'Switch to ${isArabic ? 'English' : 'Arabic'}',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestCard(String title, Widget priceWidget) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF4B5768),
            ),
          ),
          SizedBox(height: 8.h),
          priceWidget,
        ],
      ),
    );
  }
} 