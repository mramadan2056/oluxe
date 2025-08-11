import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../styles/text_styles.dart';

class FontConsistencyTestPage extends StatelessWidget {
  const FontConsistencyTestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentLocale = Get.locale;
    final isArabic = currentLocale?.languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Font Consistency Test'),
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
            
            // AppTextStyle Tests
            _buildAppTextStyleTests(),
            
            SizedBox(height: 20.h),
            
            // Direct TextStyle Tests
            _buildDirectTextStyleTests(isArabic),
            
            SizedBox(height: 20.h),
            
            // Helper Method Tests
            _buildHelperMethodTests(isArabic),
            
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

  Widget _buildAppTextStyleTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AppTextStyle Tests (Should use correct font)',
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
      ],
    );
  }

  Widget _buildDirectTextStyleTests(bool isArabic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Direct TextStyle Tests (Should use correct font)',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'Direct TextStyle with fontFamily',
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
          'Direct TextStyle without fontFamily (WRONG)',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
              // Missing fontFamily - this is the problem!
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Direct TextStyle with applyFontFamily',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: AppTextStyle.applyFontFamily(
              TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF191D23),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHelperMethodTests(bool isArabic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Helper Method Tests',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'createStyle method',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: AppTextStyle.createStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'createStyle with decoration',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: AppTextStyle.createStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64748B),
              decoration: TextDecoration.lineThrough,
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