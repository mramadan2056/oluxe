import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../styles/text_styles.dart';
import '../utlis.dart';

class UpdateAlert extends StatefulWidget {
  const UpdateAlert({super.key});

  @override
  State<UpdateAlert> createState() => _UpdateAlertState();
}

class _UpdateAlertState extends State<UpdateAlert> {
  @override
  Widget build(BuildContext context) {
    return Container(
      /*   width: 400,
      height: 400,*/
      margin: EdgeInsets.symmetric(
        vertical: Get.height / 3.7,
        horizontal: Get.width / 10,
      ),
      padding: EdgeInsets.symmetric(
        // vertical: 12.h,
        horizontal: 10.w,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 50.h),
          SvgPicture.asset("assets/images/clarity_alert_line.svg"),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(
              //  vertical: 12.h,
              horizontal: 10.w,
            ),
            child: Text(
              "update_alert_test".tr,
              style: AppTextStyle.styleSize18Weight700.copyWith(),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30.h),
          GestureDetector(
            onTap: () async {
              await Utils.customLaunch(
                  "https://play.google.com/store/apps/details?id=com.tocaan.whitewallet&pcampaignid=web_share");
            },
            child: Container(
              //  height: 30.h,
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 10.h),
              decoration: BoxDecoration(
                color: const Color(0xFFF2C032),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Text(
                  "update".tr,
                  style: AppTextStyle.styleSize18Weight700.copyWith(),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
