import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/features/hotels/view/screens/hotel_details_screen.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/networking/models/home_models.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/app_images.dart';

class VendorsListWidget extends StatelessWidget {
  final List<VendorRecord> vendors;
  final String displayType;

  const VendorsListWidget({
    super.key,
    required this.vendors,
    this.displayType = 'list',
  });

  @override
  Widget build(BuildContext context) {
    if (vendors.isEmpty) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: AppColors.greyTextColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.hotel_outlined,
                size: 48,
                color: AppColors.greyTextColor,
              ),
              const SizedBox(height: 8),
              Text(
                'no_hotels_available'.tr,
                style: AppTextStyle.styleSize14Weight400.copyWith(
                  color: AppColors.greyTextColor,
                ),
              ),
            ],
          ),
        ),
      );
    }

    switch (displayType) {
      case 'carousel':
        return _buildCarouselView();
      case 'grid':
        return _buildGridView();
      default:
        return _buildListView();
    }
  }

  Widget _buildListView() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: vendors.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final vendor = vendors[index];
        return _buildVendorCard(vendor);
      },
    );
  }

  Widget _buildCarouselView() {
    return SizedBox(
      height: 280.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: vendors.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final vendor = vendors[index];
          return SizedBox(
            width: 250.w,
            child: _buildVendorCard(vendor),
          );
        },
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: vendors.length,
      itemBuilder: (context, index) {
        final vendor = vendors[index];
        return _buildVendorCard(vendor);
      },
    );
  }

Widget _buildVendorCard(VendorRecord vendor) {
  return InkWell(
    onTap: () {
      // Navigate to hotel details
      Get.toNamed(Routes.hotelDetailsScreen, arguments: vendor);
    },
    child: Container(
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hotel Image with Network Fallback
          ClipRRect(
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(8),
              topEnd: Radius.circular(8),
            ),
            child: AppImage.network(
              vendor.mainImage,
              height: 190.h,
              width: double.infinity,
               // Single fallback URL
              fallbackNetworkUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
              // Multiple fallback URLs for search
              fallbackSearchUrls: FallbackImageSearcher.getFallbackUrls('hotel'),
            ),
          ),
          
          // Hotel Details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vendor.name ?? '',
                  style: AppTextStyle.styleSize18Weight700,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                if (vendor.address != null)
                  Text(
                    vendor.address!,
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
 