import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/error_widget.dart';
import 'package:oluxe/core/constants/loading_widget.dart';
import 'package:oluxe/core/widgets/discount_badge_widget.dart';
import 'package:oluxe/features/home/view/screens/home_controller.dart';
import 'package:oluxe/features/home/view/widgets/dynamic_section_renderer.dart';
import 'package:oluxe/features/home/view/widgets/image_slider.dart';
 import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constants/app_colors.dart';  
import '../../../../core/styles/text_styles.dart';
  double _parsePrice(dynamic price) {
    if (price == null) return 0.0;
    if (price is double) return price;
    if (price is int) return price.toDouble();
    if (price is String) {
      try {
        return double.parse(price.replaceAll(RegExp(r'[^\d.]'), ''));
      } catch (e) {
        return 0.0;
      }
    }
    return 0.0;
  }
class HomeComponent extends StatelessWidget {
  const HomeComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Obx(() {
      final homeState = controller.homeData.value;

      // Modern Loading State
      if (homeState.loading) {
        return const ModernLoadingWidget(
          type: LoadingType.pulse,
          message: 'loading', // Use your translation key
          primaryColor: AppColors.goldColor,
          size: 120,
          showMessage: true,
        );
      }

      // Error State
      if (homeState.error) {
        return CustomErrorWidget(
          message: homeState.message,
          onRetry: () => controller.refreshData(),
        );
      }

      // Success State - Dynamic sections rendering
      return RefreshIndicator(
        onRefresh: () async => controller.refreshData(),
        color: AppColors.goldColor,
        child: SingleChildScrollView(
          child: Column(
            children: [
                SizedBox(height: 26.h),
       
              // Ads Slider - if exists
              if (controller.hasSectionType('ads'))
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 8),
                  child: ApiImageSlider(
                    adsData: controller.adsData,
                    onAdTap: (link) {
                      print('link: $link');
                      if (link != null && link.isNotEmpty) {
                        print('link2: $link');
                        launchUrl(Uri.parse(link));
                      }
                    },
                  ),
                ),
              
              // Dynamic Sections Rendering
              ...controller.allSections.map((section) {
                return DynamicSectionRenderer(
                  section: section,
                  controller: controller,
                );
              }).toList(),
            ],
          ),
        ),
      );
    });
  }
}
