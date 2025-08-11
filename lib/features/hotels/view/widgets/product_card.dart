import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/widgets/app_images.dart';
import 'package:oluxe/core/widgets/price_display_widget.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 151.w,
        height: 180.h, // Increased height to prevent overflow
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Product Image with Badges
            Center(child: _buildProductImage()),
            
            SizedBox(height: 10.h), // Reduced spacing
            
            // Product Title
            _buildProductTitle(),
            
            SizedBox(height: 6.h), // Reduced spacing
            
            // Pricing Section - Updated with PriceDisplayWidget
            Expanded(child: _buildPricingSection()), // Use Expanded to fill remaining space
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Stack(
      children: [
        // Main Image Container
        Container(
          width: 140.w,
          height: 100.h,
          decoration: BoxDecoration(
            color: const Color(0xFFE7EAEE),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: AppImage.network(
              product.mainImage ?? '',
              width: 91.w,
              height: 100.h,
              fit: BoxFit.cover,
              fallbackNetworkUrl: 'https://via.placeholder.com/91x100/E7EAEE/64748B?text=Product',
            ),
          ),
        ),
        
        // Type Badge
        if (product.type != null)
          PositionedDirectional(
            top: 4.h,
            end: 4.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: _getTypeBadgeColor(),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                _getTypeText(),
                style: TextStyle(
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
       
      ],
    );
  }

  Widget _buildProductTitle() {
    return  Text(
        product.title ?? 'product_name'.tr,
        style: TextStyle(
          color: const Color(0xFF191D23), // Neutral-900
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          height: 1.20,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
     );
  }

  Widget _buildPricingSection() {
    return  Container(
        padding: EdgeInsets.symmetric(vertical: 2.h), // Reduced padding for consistency
        child: PriceDisplayWidget(
          product: product,
          width: 130.w,
       
      ),
    );
  }



  Color _getTypeBadgeColor() {
    if (product.isService) {
      return AppColors.goldColor;
    } else if (product.isProduct) {
      return AppColors.tealColor;
    }
    return const Color(0xFF64748B);
  }

  String _getTypeText() {
    if (product.isService) {
      return 'service'.tr;
    } else if (product.isProduct) {
      return 'product'.tr;
    }
    return 'item'.tr;
  }
}
