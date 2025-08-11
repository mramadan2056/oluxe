import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:oluxe/core/constants/app_colors.dart';

class EmptyCartWidget extends StatelessWidget {
  const EmptyCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 428.w,
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Empty Cart Icon
          Container(
            width: 120.w,
            height: 120.h,
          child: Image.asset(
                'assets/images/empty_cart.png',
                width: 120.w,
                height: 120.h,
                fit: BoxFit.cover,
              ),
          ),
          
          SizedBox(height: 24.h),
          
          // Empty Title
          Text(
            'empty_cart_title'.tr,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: Color(0xFF191D23),
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: 8.h),
          
          // Empty Description
          Text(
            'empty_cart_description'.tr,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xFF4B5768),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: 32.h),
          
          // // Start Shopping Button
          // AppButton(
          //   text: 'start_shopping'.tr,
          //   onClick: () =>  Get.offAllNamed(Routes.mainNavigationScreen),
          //   width: 200.w,
          //   height: 50.h,
          //   isHasGradient: true,
          //  ),
        ],
      ),
    );
  }
}
