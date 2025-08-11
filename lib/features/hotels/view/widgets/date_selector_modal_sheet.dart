import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/loading_widget.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../controllers/product_details_controller.dart';

class TimePickerBottomSheet extends StatelessWidget {
  final ProductDetailsController c = Get.find<ProductDetailsController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 16.h,
        left: 16.w,
        right: 16.w,
        bottom: 24.h + MediaQuery.of(context).viewPadding.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Obx(() {
        if (c.isLoadingTimeSlots) {
          return const Center(child: ModernLoadingWidget(type: LoadingType.breathing, size: 80));
        }
        if (c.hasTimeSlotsError) {
          return _errorSection();
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _grip(),
            SizedBox(height: 12.h),
            _dateChips(),
            SizedBox(height: 20.h),
            _timeGrid(),
            SizedBox(height: 24.h),
            _confirmBtn(),
          ],
        );
      }),
    );
  }

  /* ───────────────── widgets ───────────────── */

  Widget _grip() => Container(
        width: 40.w,
        height: 4.h,
        decoration: BoxDecoration(
          color: AppColors.greyTextColor.withOpacity(.3),
          borderRadius: BorderRadius.circular(4),
        ),
      );

  Widget _dateChips() => SizedBox(
        height: 42.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: c.availableDates.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (_, i) {
            final slot   = c.availableDates[i];
            final chosen = c.selectedDateIndex.value == i;
            return ChoiceChip(
              label: Text(slot.dateTitle ?? '', style: TextStyle(fontSize: 12.sp)),
              selected: chosen,
              onSelected: (_) => c.selectDate(i),
              selectedColor: AppColors.goldColor,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: chosen ? Colors.white : AppColors.blackColor,
                fontWeight: FontWeight.w600,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: AppColors.greyTextColor.withOpacity(.2)),
              ),
            );
          },
        ),
      );

  Widget _timeGrid() {
    final times = c.selectedDate?.times ?? [];
    if (times.isEmpty) {
      return Text('no_times_available'.tr,
          style: AppTextStyle.styleSize14Weight400.copyWith(color: AppColors.greyTextColor));
    }
    return GridView.builder(
      shrinkWrap: true,
      itemCount: times.length,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 2.8),
      itemBuilder: (_, i) {
        final t     = times[i];
        final chose = c.selectedTimeIndex.value == i;
        return GestureDetector(
          onTap: () => c.selectTime(i),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: chose ? AppColors.goldColor : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: chose ? AppColors.goldColor : AppColors.greyTextColor.withOpacity(.3),
              ),
            ),
            child: Text(
              '${t.timeFrom ?? ''} – ${t.timeTo ?? ''}',
              style: AppTextStyle.styleSize12Weight700.copyWith(
                color: chose ? Colors.white : AppColors.blackColor,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _confirmBtn() => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: c.canAddToCart ? () { Get.back(); } : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.goldColor,
            disabledBackgroundColor: AppColors.greyTextColor.withOpacity(.4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            padding: EdgeInsets.symmetric(vertical: 14.h),
          ),
          child: Text('confirm'.tr, style: AppTextStyle.styleSize16Weight700),
        ),
      );

  Widget _errorSection() => Column(
        children: [
          Icon(Icons.error_outline, color: Colors.red, size: 48),
          SizedBox(height: 12.h),
          Text(c.timeSlotsErrorMessage,
              style: AppTextStyle.styleSize14Weight400.copyWith(color: Colors.red)),
          SizedBox(height: 20.h),
          ElevatedButton(
            onPressed: () => c.fetchTimeSlots(),
            child: Text('try_again'.tr),
          ),
        ],
      );
}
