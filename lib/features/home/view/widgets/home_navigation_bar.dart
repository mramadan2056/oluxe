import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/image_paths.dart';
import '../../../../core/helpers/lang/lang_keys.dart';
import '../../../../core/styles/text_styles.dart';

class HomeNavigationBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const HomeNavigationBar({
    super.key,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
      ),
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            0,
            LangKeys.home,
            ImagePaths.homeSelected,
            ImagePaths.home,
          ),
          _buildNavItem(
            1,
            LangKeys.cart,
            ImagePaths.bagSelected,
            ImagePaths.bag,
          ),
          _buildNavItem(
            2,
            LangKeys.orders,
            ImagePaths.ordersSelected,
            ImagePaths.orders,
          ),
          _buildNavItem(
            3,
            LangKeys.more,
            ImagePaths.moreSelected,
            ImagePaths.more,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    int itemIndex,
    String title,
    String selectedIcon,
    String unselectedIcon,
  ) {
    final bool isSelected = itemIndex == index;

    return GestureDetector(
      onTap: () => onTap(itemIndex),
      behavior: HitTestBehavior.translucent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            isSelected ? selectedIcon : unselectedIcon,
            width: 20.sp,
            height: 20.sp,
          ),
          SizedBox(height: 4.h),
          Text(
            title,
            style: AppTextStyle.styleSize12Weight400.copyWith(
              color: isSelected ? Color(0xff23545D) : Color(0xff4B5768),
            ),
          ),
        ],
      ),
    );
  }
}
