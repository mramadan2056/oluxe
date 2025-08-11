import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/networking/models/cart.dart';
import 'package:oluxe/core/styles/text_styles.dart';
import 'package:oluxe/core/widgets/app_images.dart';
import 'package:oluxe/core/widgets/price_display_widget.dart';

class CartItemWidget extends StatelessWidget {
  final dynamic cartItem;
  final Function(int) onUpdateQuantity;
  final VoidCallback onRemove;

  const CartItemWidget({
    super.key,
    required this.cartItem,
    required this.onUpdateQuantity,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final bool isService = _isServiceItem();
    
    return Container(
      width: 343.w,
      height: isService ? 140.h : 97.h, // Extra height for service info
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            // Product Image (Left side for English)
            _buildProductImage(),
            
            SizedBox(width: 12.w),
            
            // Product Info (Right side for English)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Left align for English
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Product Name with Service Badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          cartItem.title ?? 'unknown_item'.tr,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF191D23),
                            height: 1.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                         ),
                      ),
                      if (isService) _buildServiceBadge(),
                    ],
                  ),
                  
                  SizedBox(height: 8.h),
                  
                  // Service Date & Time (Only for services)
                  if (isService) ...[
                    _buildServiceDateTime(),
                    SizedBox(height: 8.h),
                  ],
                  
                  // Price and Controls Row
                  Row(
                    children: [
                      // Price Display Widget (Left side)
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 2.h), // Reduced padding for consistency
                        child: PriceDisplayWidget(
                          originalPrice: _parsePrice(cartItem.originalPrice),
                          discountedPrice: cartItem.hasDiscount ? _parsePrice(cartItem.price) : null,
                          showDiscount: cartItem.hasDiscount ?? false,
                          width: 120.w,
                        ),
                      ),
                      
                      const Spacer(),
                      
                      // Controls (Right side for English)
                      isService 
                          ? _buildServiceControls()
                          : _buildProductControls(),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildProductImage() {
    return Container(
      width: 73.w,
      height: 73.h,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8F9),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: cartItem.image != null
            ? AppImage.network(
                cartItem.image!,
                fit: BoxFit.cover,
                fallbackNetworkUrl: 'https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg',
              )
            : Container(
                color: const Color(0xFFF7F8F9),
                child: Icon(
                  Icons.shopping_bag,
                  color: Colors.grey[400],
                  size: 32.sp,
                ),
              ),
      ),
    );
  }
  
  Widget _buildServiceBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        'service'.tr,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
  
  Widget _buildServiceDateTime() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.access_time,
            size: 12.sp,
            color: AppColors.primaryColor,
          ),
          SizedBox(width: 4.w),
          Text(
            _formatServiceDateTime(),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
  
  /// Service Controls - Only Remove Option
  Widget _buildServiceControls() {
    return GestureDetector(
      onTap: onRemove,
      child: Container(
        width: 36.w,
        height: 36.h,
        decoration: BoxDecoration(
          color: AppColors.errorColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: AppColors.errorColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.delete_outline,
            size: 20.sp,
            color: AppColors.errorColor,
          ),
        ),
      ),
    );
  }
  
  /// Product Controls - Add/Remove Quantity
  Widget _buildProductControls() {
    return Container(
      width: 100.w,
      height: 32.h,
      
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [

          // Increase Button (Right for English)
          _buildControlButton(
            icon: 'add',
            onTap: () => onUpdateQuantity(cartItem.qty + 1),
            isDestructive: false,
          ),
        
          
          // Quantity Display (Center)
          Container(
            width: 32.w,
            child: Text(
              '${cartItem.qty ?? 1}',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
              // Decrease/Remove Button (Left for English)
          _buildControlButton(
            icon:  'minus',
            onTap: () {
              if (cartItem.qty <= 1) {
                onRemove();
              } else {
                onUpdateQuantity(cartItem.qty - 1);
              }
            },
            isDestructive: cartItem.qty <= 1,
          ),
        ],
      ),
    );
  }
  
  Widget _buildControlButton({
    required dynamic icon,
    required VoidCallback onTap,
    required bool isDestructive,
  }) {
    return icon == Icons.delete_outline ? GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24.w,
        height: 24.h,
        decoration: BoxDecoration(
          color: isDestructive 
              ? AppColors.errorColor.withOpacity(0.1)
              : AppColors.goldColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(
          icon,
          size: 24.sp,
          color: isDestructive ? AppColors.errorColor : AppColors.goldColor,
        ),
      ),
    ) :  GestureDetector(
      onTap: onTap,
      child:  SvgPicture.asset(
        'assets/images/$icon.svg',
      
      ));
  }
  
  /// Helper method to determine if cart item is a service
  bool _isServiceItem() {
    return cartItem.productType == 'service' ||
           (cartItem.date != null && cartItem.time != null);
  }
  
  /// Format service date and time
  String _formatServiceDateTime() {
    if (cartItem.date != null) {
      String dateTime = cartItem.date;
      
      if (cartItem.time != null) {
        dateTime += ', ${cartItem.time}';
      }
      
      return dateTime;
    }
    
    return 'service_booking'.tr;
  }
  
  /// Format time with English indicators
  String _formatTime(String time) {
    // Convert Arabic time indicators to English
    String formattedTime = time
        .replaceAll('ص', ' AM')
        .replaceAll('م', ' PM')
        .replaceAll('صباحاً', ' AM')
        .replaceAll('صباحا', ' AM')
        .replaceAll('صباح', ' AM')
        .replaceAll('مساءً', ' PM')
        .replaceAll('مساءا', ' PM')
        .replaceAll('مساء', ' PM')
        .trim();
    
    return formattedTime;
  }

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
}
