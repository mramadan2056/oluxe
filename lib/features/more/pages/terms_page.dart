import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TermsPage extends StatelessWidget {
  final String content;
  const TermsPage({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    return Scaffold(
      appBar: AppBar(title: Text('terms'.tr)),
      backgroundColor: const Color(0xFFFAFAFA),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Text(
          content,
          textAlign: TextAlign.start,
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFF404A59),
            height: 1.5,
          ),
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        ),
      ),
    );
  }
}




