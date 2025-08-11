import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/repositories/services_repository.dart';
import 'package:oluxe/core/networking/models/app_settings.dart';
import 'package:oluxe/core/networking/loading_state.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          _buildAppBar(isArabic),
          Expanded(
            child: _buildContent(isArabic),
          ),
          _buildHomeIndicator(),
        ],
      ),
    );
  }

  Widget _buildAppBar(bool isArabic) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.00, 0.01),
          end: Alignment(1.00, 0.97),
          colors: [Color(0xFF0B1213), Colors.black],
        ),
      ),
      child: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.arrow_back_ios_rounded,
                  color: const Color(0xFFF7F8F9),
                  size: 20.sp,
                ),
              ),
              Expanded(
                child: Text(
                  isArabic ? 'عن التطبيق' : 'About App',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFFF7F8F9),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.20,
                  ),
                ),
              ),
              SizedBox(width: 48.w),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(bool isArabic) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: FutureBuilder<LoadingState<AppSettings>>(
        future: ServicesRepository().getAppSettings(),
        builder: (context, snapshot) {
          final String aboutFromApi = snapshot.hasData && snapshot.data!.success
              ? (snapshot.data!.data?.other.aboutUs ?? '')
              : '';
          return Column(
            children: [
              SizedBox(height: 32.h),
              _buildMainContent(isArabic, override: aboutFromApi),
              SizedBox(height: 32.h),
              _buildAppInformation(isArabic),
              SizedBox(height: 100.h),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMainContent(bool isArabic, {String? override}) {
    final String defaultContentAr = '''يوفر تطبيق الفندق الخاص بنا تجربة فريدة ومتميزة للضيوف، حيث يمكنهم الوصول إلى جميع الخدمات الفندقية بسهولة ويسر. من خدمة الغرف إلى حجز المطاعم والسبا، كل ما يحتاجه الضيف متاح في متناول يده.

تم تصميم التطبيق ليكون سهل الاستخدام ومتاح باللغتين العربية والإنجليزية، مما يضمن تجربة مريحة لجميع الضيوف. يمكن للضيوف طلب خدمة الغرف، حجز الطاولات في المطاعم، تحديد مواعيد في السبا، والتواصل مع خدمة الكونسيرج بنقرة واحدة.

نحن نسعى لتقديم أفضل تجربة ضيافة رقمية تجمع بين الفخامة والتكنولوجيا الحديثة، مما يجعل إقامة الضيوف أكثر راحة ومتعة.''';
    final String defaultContentEn = '''Our hotel app provides a unique and distinguished experience for guests, allowing them to access all hotel services with ease and convenience. From room service to restaurant and spa bookings, everything a guest needs is available at their fingertips.

The app is designed to be user-friendly and available in both Arabic and English, ensuring a comfortable experience for all guests. Guests can order room service, book restaurant tables, schedule spa appointments, and communicate with concierge services with just one tap.

We strive to provide the best digital hospitality experience that combines luxury with modern technology, making guests' stays more comfortable and enjoyable. Our comprehensive platform ensures seamless service delivery throughout your stay.''';

    final String content = (override != null && override.trim().isNotEmpty)
        ? override
        : (isArabic ? defaultContentAr : defaultContentEn);

    return Container(
      width: 343.w,
      child: Text(
        content,
        textAlign: TextAlign.left,
        style: TextStyle(
          color: const Color(0xFF404A59),
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          height: 1.50,
        ),
      ),
    );
  }

  Widget _buildAppInformation(bool isArabic) {
    return Container(
      width: 343.w,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App Header
          Row(
            children: [
              Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFAE1E25),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.hotel_rounded,
                  color: Colors.white,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'تطبيق الفندق الفاخر' : 'Luxury Hotel App',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF191D23),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    isArabic ? 'الإصدار 1.11.1' : 'Version 1.11.1',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          SizedBox(height: 20.h),
          
          // App Features
          _buildFeaturesList(isArabic),
          
          SizedBox(height: 20.h),
          
          // Developer Info
          _buildDeveloperInfo(isArabic),
        ],
      ),
    );
  }

  Widget _buildFeaturesList(bool isArabic) {
    final List<String> features = isArabic 
        ? [
            'خدمة الغرف على مدار الساعة',
            'حجوزات المطاعم',
            'حجز السبا والعافية',
            'خدمات الكونسيرج',
            'دعم متعدد اللغات',
            'إشعارات فورية',
          ]
        : [
            '24/7 Room Service',
            'Restaurant Reservations',
            'Spa & Wellness Booking',
            'Concierge Services',
            'Multilingual Support',
            'Real-time Notifications',
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isArabic ? 'مميزات التطبيق' : 'App Features',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF191D23),
          ),
        ),
        
        SizedBox(height: 12.h),
        
        ...features.map((feature) => Container(
          margin: EdgeInsets.only(bottom: 8.h),
          child: Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: const Color(0xFFAE1E25),
                size: 16.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  feature,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ),
            ],
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildDeveloperInfo(bool isArabic) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isArabic ? 'تطوير' : 'Developed by',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF374151),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            isArabic ? 'شركة توكان' : 'Token Company',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFAE1E25),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            isArabic 
                ? 'شركة رائدة في تطوير البرمجيات متخصصة في تطبيقات الهاتف المحمول والحلول الرقمية'
                : 'Leading software development company specializing in mobile applications and digital solutions',
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF6B7280),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Container(
      width: double.infinity,
      height: 34.h,
      color: Colors.white,
      child: Center(
        child: Container(
          width: 134.w,
          height: 5.h,
          decoration: BoxDecoration(
            color: const Color(0xFF171717),
            borderRadius: BorderRadius.circular(83.33.r),
          ),
        ),
      ),
    );
  }
}
