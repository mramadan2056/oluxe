import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/features/more/more_logic.dart';
import 'package:oluxe/features/more/more_state.dart';
import 'package:oluxe/features/more/widgets/language_bottom.dart';
import 'package:oluxe/features/more/widgets/more_menu.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:oluxe/core/helpers/links_utils.dart';
 
class MorePage extends StatelessWidget {
  MorePage({Key? key}) : super(key: key);

  final MoreLogic logic = Get.put(MoreLogic());
  final MoreState state = Get.find<MoreLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
         
          
          // Main Content
          Expanded(
            child: GetBuilder<MoreLogic>(
              builder: (_) => AnimatedBuilder(
                animation: state.fadeAnimation,
                builder: (_, __) => FadeTransition(
                  opacity: state.fadeAnimation,
                  child: SlideTransition(
                    position: state.slideAnimation,
                    child: _buildContent(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
 
  Widget _buildContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          SizedBox(height: 16.h),
          
          // Menu Items
          _buildMenuSection(),
          
          SizedBox(height: 40.h),
          
          // Version Info
          _buildVersionInfo(),
          
          
          // Developer Info
          _buildDeveloperInfo(),
          
          SizedBox(height: 100.h), // Space for bottom navigation
        ],
      ),
    );
  }

  Widget _buildMenuSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFFF7F8F9),
          width: 1.w,
        ),
      ),
      child: Column(
        children: [
          // Language
          MoreMenuItem(
            title: 'language'.tr,
            subtitle: logic.getCurrentLanguageName(),
            icon:'langauge.svg',
            onTap: () => _showLanguageBottomSheet(),
            isFirst: true,
          ),
          
          // About App
          MoreMenuItem(
            title: 'about_app'.tr,
            icon: 'info.svg',
            onTap: () => logic.navigateToAboutApp(),
          ),
          
          // FAQ
          MoreMenuItem(
            title: 'faq'.tr,
            icon: 'question.svg',
            onTap: () => logic.navigateToFAQ(),
          ),

          // Privacy Policy
          MoreMenuItem(
            title: 'privacy'.tr,
            icon: 'info.svg',
            onTap: () => logic.navigateToPrivacy(),
          ),

          // Terms & Conditions
          MoreMenuItem(
            title: 'terms'.tr,
            icon: 'info.svg',
            onTap: () => logic.navigateToTerms(),
          ),
          
          // Contact Us
          MoreMenuItem(
            title: 'contact_us'.tr,
            icon: 'contact_us.svg',
            onTap: () => logic.navigateToContactUs(),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildVersionInfo() {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final textStyle = TextStyle(
          color: const Color(0xFF323A46),
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          height: 1.50,
        );

        final String versionLabel = snapshot.hasData
            ? 'Version ${snapshot.data!.version}'
            : 'Version';

        final Widget content = Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
          child: Text(versionLabel, style: textStyle),
        );

        if (!snapshot.hasData) {
          return content;
        }

        return InkWell(
          onTap: () => LinkHelper.openLink('https://tocaan.com'),
          child: content,
        );
      },
    );
  }

  Widget _buildDeveloperInfo() {
    return InkWell(
          onTap: () => LinkHelper.openLink('https://tocaan.com'),
          child:Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Text(
        'تصميم وبرمجه توكان',
        style: TextStyle(
          color: const Color(0xFF4B5768),
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          height: 1.50,
        ),
      ),
    ));
  }

  void _showLanguageBottomSheet() {
    showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const LanguageBottomSheet(),
    );
  }
}
