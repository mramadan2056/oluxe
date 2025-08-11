//  features/home/view/widgets/shimmer_components.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:oluxe/core/constants/app_colors.dart';

/// Central wrapper – one shimmer wave for all skeletons
Widget _wrapper({required Widget child, double? height}) {
  return Shimmer.fromColors(
    baseColor: const Color(0xFFEFEFF3),
    highlightColor: AppColors.goldColor.withOpacity(.25),
    period: const Duration(milliseconds: 1100),
    child: SizedBox(height: height, child: child),
  );
}

/// 1. Main-categories – thin “chips” row
Widget categoriesShimmer() => _wrapper(
      height: 27.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        itemCount: 6,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (_, __) => Container(
          width: 90.w,
          height: 30.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    );

/// 2. Sub-categories – square cards (5 × 100)
Widget subCategoriesShimmer() => _wrapper(
      height: 30.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        itemCount: 5,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (_, __) => Container(
          width: 100.w,
          height: 30.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    );

/// 3. Products grid (2 × 3) – card skeleton with image & text rows
Widget productGridShimmer() => Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: _wrapper(
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 151 / 170,
          ),
          itemCount: 6,
          itemBuilder: (_, __) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // image placeholder
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                  ),
                ),
              ),
              // text rows
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 12,
                        width: 90.w,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 10,
                        width: 60.w,
                        color: Colors.white,
                      ),
                      const Spacer(),
                      Container(
                        height: 12,
                        width: 40.w,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
