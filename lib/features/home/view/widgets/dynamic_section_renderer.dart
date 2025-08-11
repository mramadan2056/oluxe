import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/networking/models/home_models.dart';
import '../../../../core/styles/text_styles.dart';
import '../screens/home_controller.dart';
import 'vendors_list_widget.dart';

class DynamicSectionRenderer extends StatelessWidget {
  final HomeData section;
  final HomeController controller;

  const DynamicSectionRenderer({
    super.key,
    required this.section,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // Skip ads section as it's handled separately
    if (section.type == 'ads') {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dynamic Section Title from API
          Text(
            section.title ?? section.type ?? 'section'.tr,
            style: AppTextStyle.styleSize18Weight400.copyWith(
              color: AppColors.blackColor,
            ),
          ),
          const SizedBox(height: 11),
          
          // Dynamic Content Based on Section Type
          _buildSectionContent(),
        ],
      ),
    );
  }

  Widget _buildSectionContent() {
    switch (section.type) {
      case 'vendors':
        return VendorsListWidget(
          vendors: section.records?.cast<VendorRecord>() ?? [],
          displayType:  'list',
        );
      
      // case 'categories':
      //   return _buildCategoriesSection();
      
      case 'featured':
        return _buildFeaturedSection();
      
      default:
        return _buildDefaultSection();
    }
  }

  // Widget _buildCategoriesSection() {
  //   final categories = section.records?.cast<CategoryRecord>() ?? [];
    
  //   if (categories.isEmpty) {
  //     return Container(
  //       height: 100,
  //       decoration: BoxDecoration(
  //         color: AppColors.greyTextColor.withOpacity(0.1),
  //         borderRadius: BorderRadius.circular(12),
  //       ),
  //       child: Center(
  //         child: Text(
  //           'no_categories_available'.tr,
  //           style: AppTextStyle.styleSize14Weight400.copyWith(
  //             color: AppColors.greyTextColor,
  //           ),
  //         ),
  //       ),
  //     );
  //   }

  //   return SizedBox(
  //     height: 100,
  //     child: ListView.separated(
  //       scrollDirection: Axis.horizontal,
  //       itemCount: categories.length,
  //       separatorBuilder: (context, index) => const SizedBox(width: 12),
  //       itemBuilder: (context, index) {
  //         final category = categories[index];
  //         return Container(
  //           width: 80,
  //           decoration: BoxDecoration(
  //             color: AppColors.whiteColor,
  //             borderRadius: BorderRadius.circular(12),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: AppColors.blackColor.withOpacity(0.08),
  //                 blurRadius: 8,
  //                 offset: const Offset(0, 2),
  //               ),
  //             ],
  //           ),
  //           child: Column(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Image.network(
  //                 category.image ?? '',
  //                 width: 40,
  //                 height: 40,
  //                 errorBuilder: (context, error, stackTrace) {
  //                   return Icon(
  //                     Icons.category,
  //                     size: 40,
  //                     color: AppColors.greyTextColor,
  //                   );
  //                 },
  //               ),
  //               const SizedBox(height: 8),
  //               Text(
  //                 category.name ?? '',
  //                 style: AppTextStyle.styleSize12Weight400.copyWith(
  //                   color: AppColors.blackColor,
  //                 ),
  //                 textAlign: TextAlign.center,
  //                 maxLines: 1,
  //                 overflow: TextOverflow.ellipsis,
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  Widget _buildFeaturedSection() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.goldColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          'featured_section'.tr,
          style: AppTextStyle.styleSize16Weight600.copyWith(
            color: AppColors.goldColor,
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultSection() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.greyTextColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.widgets,
              size: 48,
              color: AppColors.greyTextColor,
            ),
            const SizedBox(height: 8),
            Text(
              section.type ?? 'unknown_section'.tr,
              style: AppTextStyle.styleSize14Weight400.copyWith(
                color: AppColors.greyTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
