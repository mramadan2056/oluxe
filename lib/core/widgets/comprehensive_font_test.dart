import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../styles/text_styles.dart';
import 'price_display_widget.dart';
import 'discount_badge_widget.dart';

class ComprehensiveFontTestPage extends StatelessWidget {
  const ComprehensiveFontTestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentLocale = Get.locale;
    final isArabic = currentLocale?.languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Comprehensive Font Test'),
        backgroundColor: const Color(0xFF0B1213),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Language Info
            _buildLanguageInfo(isArabic),
            
            SizedBox(height: 20.h),
            
            // App Text Styles Test
            _buildAppTextStylesTest(),
            
            SizedBox(height: 20.h),
            
            // Price Display Test
            _buildPriceDisplayTest(),
            
            SizedBox(height: 20.h),
            
            // Discount Badge Test
            _buildDiscountBadgeTest(),
            
            SizedBox(height: 20.h),
            
            // Custom Text Test
            _buildCustomTextTest(isArabic),
            
            SizedBox(height: 20.h),
            
            // Mixed Content Test
            _buildMixedContentTest(isArabic),
            
            SizedBox(height: 20.h),
            
            // Switch Language Button
            _buildLanguageSwitch(isArabic),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageInfo(bool isArabic) {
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
            style: AppTextStyle.styleSize18Weight700,
          ),
          SizedBox(height: 8.h),
          Text(
            'Language: ${isArabic ? 'Arabic' : 'English'}',
            style: AppTextStyle.styleSize14Weight400,
          ),
          Text(
            'Font: ${isArabic ? 'Zain' : 'System Default'}',
            style: AppTextStyle.styleSize14Weight400,
          ),
          Text(
            'Locale: ${Get.locale?.languageCode ?? 'Unknown'}',
            style: AppTextStyle.styleSize14Weight400,
          ),
        ],
      ),
    );
  }

  Widget _buildAppTextStylesTest() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'App Text Styles Test',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'styleSize10Weight400',
          Text('Sample Text 10', style: AppTextStyle.styleSize10Weight400),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'styleSize12Weight400',
          Text('Sample Text 12', style: AppTextStyle.styleSize12Weight400),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'styleSize14Weight400',
          Text('Sample Text 14', style: AppTextStyle.styleSize14Weight400),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'styleSize16Weight400',
          Text('Sample Text 16', style: AppTextStyle.styleSize16Weight400),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'styleSize18Weight700',
          Text('Sample Text 18 Bold', style: AppTextStyle.styleSize18Weight700),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'styleSize20Weight700',
          Text('Sample Text 20 Bold', style: AppTextStyle.styleSize20Weight700),
        ),
      ],
    );
  }

  Widget _buildPriceDisplayTest() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Price Display Test',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'Single Price',
          PriceDisplayWidget(
            originalPrice: 100,
            width: 320.w,
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Discount Price',
          PriceDisplayWidget(
            originalPrice: 100,
            discountedPrice: 125,
            showDiscount: true,
            width: 320.w,
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountBadgeTest() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Discount Badge Test',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'Discount 20%',
          DiscountBadgeWidget(
            discountPercentage: 20,
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Discount 50%',
          DiscountBadgeWidget(
            discountPercentage: 50,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomTextTest(bool isArabic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Custom Text Test',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'Arabic Text',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
              fontFamily: isArabic ? 'Zain' : null,
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Numbers Test',
          Text(
            '1234567890',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
              fontFamily: isArabic ? 'Zain' : null,
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Mixed Content',
          Text(
            isArabic ? 'السعر: 100 د.ك' : 'Price: 100 KWD',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
              fontFamily: isArabic ? 'Zain' : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMixedContentTest(bool isArabic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mixed Content Test',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'Product Card Style',
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? 'منتج فاخر' : 'Luxury Product',
                  style: AppTextStyle.styleSize16Weight600,
                ),
                SizedBox(height: 8.h),
                PriceDisplayWidget(
                  originalPrice: 150,
                  discountedPrice: 200,
                  showDiscount: true,
                  width: 200.w,
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    DiscountBadgeWidget(
                      discountPercentage: 25,
                      width: 50.w,
                      height: 20.h,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      isArabic ? 'خصم كبير' : 'Big Discount',
                      style: AppTextStyle.styleSize12Weight400,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTestCard(String title, Widget content) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6B7280),
            ),
          ),
          SizedBox(height: 4.h),
          content,
        ],
      ),
    );
  }

  Widget _buildLanguageSwitch(bool isArabic) {
    return Container(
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
    );
  }
} 