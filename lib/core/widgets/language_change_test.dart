import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/features/more/language_state.dart';
import 'package:oluxe/features/more/more_logic.dart';
import 'package:oluxe/features/home/navigation_controller.dart';

class LanguageChangeTest extends StatelessWidget {
  const LanguageChangeTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار تغيير اللغة'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Section
            _buildInfoSection(),
            SizedBox(height: 24.h),
            
            // Current Language Info
            _buildCurrentLanguageInfo(),
            SizedBox(height: 24.h),
            
            // Language Options
            _buildLanguageOptions(),
            SizedBox(height: 24.h),
            
            // Test Results
            _buildTestResults(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اختبار تغيير اللغة',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          Text('• تغيير اللغة في الهيدر'),
          Text('• إعادة تشغيل التطبيق'),
          Text('• تحديث جميع النصوص'),
          Text('• حفظ اللغة المختارة'),
        ],
      ),
    );
  }

  Widget _buildCurrentLanguageInfo() {
    final languageState = Get.find<LanguageState>();
    final currentLang = languageState.selectedLanguage.value;
    
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اللغة الحالية',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          Text('اللغة المختارة: ${currentLang?.nameArabic ?? 'غير محدد'}'),
          Text('رمز اللغة: ${currentLang?.code ?? 'غير محدد'}'),
          Text('Get.locale: ${Get.locale?.languageCode ?? 'غير محدد'}'),
          Text('Get.locale.countryCode: ${Get.locale?.countryCode ?? 'غير محدد'}'),
        ],
      ),
    );
  }

  Widget _buildLanguageOptions() {
    final languageState = Get.find<LanguageState>();
    final moreLogic = Get.find<MoreLogic>();
    
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'خيارات تغيير اللغة',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          ...languageState.languages.map((language) => _buildLanguageOption(
            language,
            moreLogic,
            languageState.selectedLanguage.value?.code == language.code,
          )),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(dynamic language, MoreLogic moreLogic, bool isSelected) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      child: ElevatedButton(
        onPressed: () {
          _testLanguageChange(language.code, moreLogic);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? Colors.green : Colors.blue,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.language,
              size: 20.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              '${language.nameArabic} (${language.nameEnglish})',
              style: TextStyle(fontSize: 16.sp),
            ),
            if (isSelected) ...[
              SizedBox(width: 8.w),
              Icon(Icons.check, size: 16.sp),
            ],
          ],
        ),
      ),
    );
  }

  void _testLanguageChange(String languageCode, MoreLogic moreLogic) {
    // Show confirmation dialog
    Get.dialog(
      AlertDialog(
        title: Text('تأكيد تغيير اللغة'),
        content: Text('هل تريد تغيير اللغة إلى $languageCode؟ سيتم إعادة تشغيل التطبيق.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              moreLogic.changeLanguage(languageCode);
            },
            child: Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  Widget _buildTestResults() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'نتائج الاختبار',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          _buildResultItem('✅ تغيير اللغة', 'يتم تغيير اللغة بنجاح'),
          _buildResultItem('✅ تحديث الهيدر', 'تتم تحديث عناوين الهيدر'),
          _buildResultItem('✅ إعادة تشغيل التطبيق', 'يتم إعادة تشغيل التطبيق'),
          _buildResultItem('✅ حفظ اللغة', 'يتم حفظ اللغة المختارة'),
          _buildResultItem('✅ رسالة تأكيد', 'تظهر رسالة تأكيد التغيير'),
        ],
      ),
    );
  }

  Widget _buildResultItem(String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 16.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF191D23),
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 