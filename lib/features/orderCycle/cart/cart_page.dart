import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/features/orderCycle/cart/widgets/cart_item_widget.dart';
import 'package:oluxe/features/orderCycle/cart/widgets/cart_summary_widget.dart';
import 'package:oluxe/features/orderCycle/cart/widgets/empty_cart_widget.dart';

class CartPage extends StatelessWidget {
  final bool? showBackAppBar;

  const CartPage({super.key, this.showBackAppBar =true});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    
    // Fetch cart items on page load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cartController.getCartItems(false);
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F9),
      body: Column(
        children: [
          // Add header back
          if (showBackAppBar == true) 
           _buildHeader(),
          
          Expanded(
            child: Obx(() {
              // Loading state
              if (cartController.cartItems.value.loading) {
                return _buildLoadingState();
              }
              
              // Error state
              if (cartController.cartItems.value.error) {
                return _buildErrorState(cartController);
              }
              
              // Empty cart state
              if (cartController.isEmpty.value) {
                return EmptyCartWidget();
              }
              
              // Cart content
              return _buildCartContent(cartController);
            }),
          ),
        ],
      ),
    );
  }
  
  Widget _buildHeader() {
    return Container(
      height: 95.h,
      width: double.infinity,
       decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(0.00, 0.01),
                      end: Alignment(1.00, 0.97),
                      colors: [const Color(0xFF0B1213), Colors.black],
                    ),),
      child: Column(
        children: [
          SizedBox(height: 44.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (showBackAppBar == true)
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(Icons.arrow_back, color: Colors.white, size: 24.w),
                  )
                else
                  Container(width: 24.w, height: 24.h),
                Text(
                  "cart".tr,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Container(width: 24.w, height: 24.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildLoadingState() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.goldColor,
        strokeWidth: 3,
      ),
    );
  }
  
  Widget _buildErrorState(CartController controller) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64.sp, color: AppColors.errorColor),
            SizedBox(height: 16.h),
            Text(
              controller.cartItems.value.message ?? 'error_occurred'.tr,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xFF393939),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () => controller.getCartItems(false),
              child: Text('retry'.tr),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildCartContent(CartController cartController) {
    return Column(
      children: [
        // Cart Items List
        Expanded(
          child: Obx(() {
            final cartItems = cartController.cartItems.value.data?.items ?? [];
            
            return ListView.separated(
              padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 20.h),
              itemCount: cartItems.length,
              separatorBuilder: (context, index) => SizedBox(height: 8.h),
              itemBuilder: (context, index) {
                final cartItem = cartItems[index];
                return CartItemWidget(
                  cartItem: cartItem,
                  onUpdateQuantity: (quantity) => _updateItemQuantity(cartItem, quantity, cartController),
                  onRemove: () => _removeItem(cartItem, cartController),
                );
              },
            );
          }),
        ),
        
        // Cart Summary & Checkout Button
        _buildBottomSection(cartController),
      ],
    );
  }
  
  Widget _buildBottomSection(CartController cartController) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Summary Section
          Obx(() => CartSummaryWidget(
            cart: cartController.cartItems.value.data!,
            onCheckout: () => _handleCheckout(cartController),
            isLoading: cartController.addToCartLoading.value.loading || 
                      cartController.removeFromCartLoading.value.loading,
          )),
          SizedBox(height: 16.h),
  
        ],
      ),
    );
  }
  
  void _handleCheckout(CartController cartController) {
    // Navigate to guest address page
    Get.toNamed(Routes.ORDER_SUMMARY, );
  }
  
  /// Enhanced update quantity method with service/product handling
  void _updateItemQuantity(dynamic cartItem, int quantity, CartController controller) {
    if (quantity <= 0) {
      _removeItem(cartItem, controller);
      return;
    }
    
    // Determine if it's a service or product
    final bool isService = _isServiceItem(cartItem);
    final productType = isService ? ProductType.service : ProductType.product;
    
    controller.updateItemQuantity(
      itemId: cartItem.id.toString(),
      productId: cartItem.id ?? 0,
      quantity: quantity,
      productType: productType,
      selectedDate: isService ? cartItem.date : null,
      selectedTimeKey: isService ? cartItem.time : null,
      notes: cartItem.notes,
      onFinish: (success) {
        if (!success) {
          Get.snackbar('error'.tr, 'error_updating_quantity'.tr);
        }
      },
    );
  }
  
  /// Enhanced remove item method with service-specific handling
  void _removeItem(dynamic cartItem, CartController controller) {
    final bool isService = _isServiceItem(cartItem);
    
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        title: Row(
          children: [
            Icon(
              isService ? Icons.event_busy : Icons.remove_shopping_cart,
              color: AppColors.errorColor,
              size: 24.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              isService ? 'cancel_booking'.tr : 'remove_item'.tr,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isService 
                  ? 'cancel_booking_confirmation'.tr 
                  : 'remove_item_confirmation'.tr,
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.textSecondary,
              ),
            ),
            if (isService && cartItem.date != null) ...[
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.errorColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.errorColor.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'booking_to_cancel'.tr,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.errorColor,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${cartItem.date} • ${cartItem.time ?? ''}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'cancel'.tr,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16.sp,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.removeFromCart(cartItem.id.toString());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            ),
            child: Text(
              isService ? 'cancel_booking'.tr : 'remove'.tr,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  /// Helper method to determine if cart item is a service
  bool _isServiceItem(dynamic cartItem) {
    return cartItem.productType == 'service' ||
     
           (cartItem.date != null && cartItem.time != null);
  }
}
