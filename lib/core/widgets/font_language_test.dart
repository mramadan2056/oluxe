import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'price_display_widget.dart';

class FontLanguageTestPage extends StatelessWidget {
  const FontLanguageTestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Font & Language Test'),
        backgroundColor: const Color(0xFF0B1213),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current Language Info
            _buildLanguageInfo(),
            
            SizedBox(height: 20.h),
            
            // Test with different prices
            _buildPriceTests(),
            
            SizedBox(height: 20.h),
            
            // Language Switch Button
            _buildLanguageSwitch(),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageInfo() {
    final currentLocale = Get.locale;
    final isArabic = currentLocale?.languageCode == 'ar';
    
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
            'Current Language Info',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF191D23),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Language Code: ${currentLocale?.languageCode ?? 'Unknown'}',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF6B7280),
            ),
          ),
          Text(
            'Country Code: ${currentLocale?.countryCode ?? 'Unknown'}',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF6B7280),
            ),
          ),
          Text(
            'Is Arabic: $isArabic',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF6B7280),
            ),
          ),
          Text(
            'Font Family: ${isArabic ? 'Zain' : 'Inter'}',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price Display Tests',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF191D23),
          ),
        ),
        SizedBox(height: 16.h),
        
        // Single price test
        _buildTestCard(
          'Single Price (100)',
          PriceDisplayWidget(
            originalPrice: 100,
            width: 320.w,
          ),
        ),
        
        SizedBox(height: 12.h),
        
        // Discount price test
        _buildTestCard(
          'Discount Price (100 / 125)',
          PriceDisplayWidget(
            originalPrice: 100,
            discountedPrice: 125,
            showDiscount: true,
            width: 320.w,
          ),
        ),
        
        SizedBox(height: 12.h),
        
        // Large price test
        _buildTestCard(
          'Large Price (999999)',
          PriceDisplayWidget(
            originalPrice: 999999,
            width: 320.w,
          ),
        ),
        
        SizedBox(height: 12.h),
        
        // Large discount test
        _buildTestCard(
          'Large Discount (999999 / 9999999)',
          PriceDisplayWidget(
            originalPrice: 999999,
            discountedPrice: 9999999,
            showDiscount: true,
            width: 320.w,
          ),
        ),
      ],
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

  Widget _buildLanguageSwitch() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          final currentLocale = Get.locale;
          final isArabic = currentLocale?.languageCode == 'ar';
          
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
          'Switch Language',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
} 