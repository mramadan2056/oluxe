import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/styles/text_styles.dart';
import 'package:oluxe/core/widgets/app_images.dart';
import 'package:oluxe/features/hotels/view/screens/hotel_details_screen.dart';
import '../../../../core/networking/models/home_models.dart';

class HotelItem extends StatelessWidget {
  final VendorRecord vendor;

  const HotelItem({
    super.key,
    required this.vendor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(Routes.hotelDetailsScreen, arguments: vendor),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dynamic Hotel Image
            ClipRRect(
              borderRadius: const BorderRadiusDirectional.only(
                topStart: Radius.circular(8),
                topEnd: Radius.circular(8),
              ),
              child: AppImage.network(
                vendor.mainImage ?? "https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg",
                height: 190.h,
                width: double.infinity,
                fit: BoxFit.cover,
                fallbackNetworkUrl: 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg',
              ),
            ),
            
            // Hotel Details Section
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Dynamic Hotel Name
                  Text(
                    vendor.name ?? 'hotel_name'.tr,
                    style: AppTextStyle.styleSize18Weight700,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  
                  // Dynamic Hotel Address
                  Text(
                    vendor.address ?? 'hotel_address'.tr,
                    style: AppTextStyle.styleSize16Weight400.copyWith(
                      color: AppColors.greyTextColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
