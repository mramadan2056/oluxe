import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../styles/text_styles.dart';

class GlobalFontTestPage extends StatelessWidget {
  const GlobalFontTestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentLocale = Get.locale;
    final isArabic = currentLocale?.languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Global Font Test'),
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
            
            // Global Theme Tests
            _buildGlobalThemeTests(),
            
            SizedBox(height: 20.h),
            
            // Extension Tests
            _buildExtensionTests(isArabic),
            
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

  Widget _buildGlobalThemeTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Global Theme Tests (Should use correct font automatically)',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'Theme.of(context).textTheme.bodyLarge',
          Builder(
            builder: (context) => Text(
              'This should use the global theme font',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Theme.of(context).textTheme.titleLarge',
          Builder(
            builder: (context) => Text(
              'This should use the global theme font',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'Theme.of(context).textTheme.headlineMedium',
          Builder(
            builder: (context) => Text(
              'This should use the global theme font',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExtensionTests(bool isArabic) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Extension Tests (.withAppFont)',
          style: AppTextStyle.styleSize18Weight700,
        ),
        SizedBox(height: 16.h),
        
        _buildTestCard(
          'TextStyle with .withAppFont extension',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
            ).withAppFont,
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'TextStyle without extension (WRONG)',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
              // Missing .withAppFont - this is the problem!
            ),
          ),
        ),
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'TextStyle with decoration and .withAppFont',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64748B),
              decoration: TextDecoration.lineThrough,
            ).withAppFont,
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
          'AppTextStyle.applyFontFamily()',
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
        
        SizedBox(height: 8.h),
        
        _buildTestCard(
          'AppTextStyle.createStyle()',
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
          'Regular TextStyle (Should use global theme)',
          Text(
            isArabic ? 'نص عربي للاختبار' : 'English Text for Testing',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF191D23),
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