import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
 import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/networking/models/cart.dart';

class CartSummaryWidget extends StatelessWidget {
  final Cart cart;
  final VoidCallback onCheckout;
  final bool isLoading;

  const CartSummaryWidget({
    super.key,
    required this.cart,
    required this.onCheckout,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375.w,
      color: Colors.white,
      child: Column(
        children: [
          // Summary Section
          Container(
            width: 343.w,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child: Column(
              children: [
                // Order Total Row
                // _buildSummaryRow(
                //   title: 'order_total'.tr,
                //   value: '${cart.subTotal ?? 0} ${'currency'.tr}',
                //   isTotal: false,
                // ),
                
                // SizedBox(height: 16.h),
                
                // // Divider
                // Container(
                //   width: 311.w,
                //   height: 0.3.h,
                //   color: Color(0xFF4B5768),
                // ),
                
                SizedBox(height: 16.h),
                
                // Final Total Row
                _buildSummaryRow(
                  title: 'total_amount'.tr,
                  value: '${cart.total ?? 0} ${'currency'.tr}',
                  isTotal: true,
                ),
              ],
            ),
          ),
          
          // Checkout Button Section
          Container(
            height: 66.h,
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child:  _buildCheckoutButton(),
          
          ),
        ],
      ),
    );
  }
  
  Widget _buildSummaryRow({
    required String title,
    required String value,
    required bool isTotal,
  }) {
    return Container(
      width: 342.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
       
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w400,
              color: isTotal ? Color(0xFF191D23) : Color(0xFF4B5768),
              height: 1.2,
            ),
            
          ),
              Text(
            value,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w400,
              color: isTotal ? Color(0xFF191D23) : Color(0xFF4B5768),
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildCheckoutButton() {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.goldColor, AppColors.yellowColor],
        ),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onCheckout,
          borderRadius: BorderRadius.circular(24.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                
                Expanded(
                  child: Center(
                    child: isLoading
                        ? SizedBox(
                            width: 20.w,
                            height: 20.h,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'checkout'.tr,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                  ),
                ),
                
              
              ],
            ),
          ),
        ),
      ),
    );
  }
}
