import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/constants/image_paths.dart';
import 'package:oluxe/core/helpers/lang/lang_keys.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/styles/text_styles.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:oluxe/core/widgets/app_images.dart';

import '../../controller/onboarding_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late OnBoardingController _onBoardingController;
  late PageController _pageController;

  @override
  void initState() {
    _onBoardingController = Get.find<OnBoardingController>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      AppImage.asset(ImagePaths.onboardingImage ,fit: BoxFit.contain,),
                      SizedBox(height: 24.h),
                      Text(
                        LangKeys.onboardingTitle,
                        style: AppTextStyle.styleSize32Weight700,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        LangKeys.onboardingTitle1,
                        style: AppTextStyle.styleSize18Weight400.copyWith(color: AppColors.greyTextColor),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              AppButton(
                onClick: () => Get.offAndToNamed(Routes.mainNavigationScreen),
                isHasGradient: true,
                text: LangKeys.start,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
