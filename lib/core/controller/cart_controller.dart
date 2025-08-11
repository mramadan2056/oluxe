import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/cart.dart';
 import 'package:oluxe/core/repositories/cart_repository.dart';
 import 'package:oluxe/core/constants/app_colors.dart';

class CartController extends GetxController {
  final CartRepository _cartRepository = Get.find<CartRepository>();
  final GuestUserController _guestController = Get.find<GuestUserController>();

  // Cart States
  var cartItems = LoadingState<Cart?>().obs;
  var addToCartLoading = LoadingState().obs;
  var removeFromCartLoading = LoadingState().obs;
  var cartCount = 0.obs;
  var isEmpty = true.obs;

  @override
  void onReady() {
    super.onReady();
    
    // Listen to cart changes
    cartItems.listen((cart) {
      if (cart.data?.items?.isNotEmpty == true && !cart.loading) {
        if (isEmpty.value) isEmpty.value = false;
        
        // Sort items by ID
        cart.data?.items?.sort((a, b) => 
          a.id.toString().compareTo(b.id.toString()));
        
        cartCount.value = cart.data?.items?.length ?? 0;
      } else {
        if (!isEmpty.value && !cart.loading) isEmpty.value = true;
        cartCount.value = 0;
      }
    });

    // Fetch cart items on startup
    getCartItems(false);
  }

  /// Add product to cart with service/product type handling
  Future<void> addToCart({
    required int productId,
    required int quantity,
    required ProductType productType,
    String? selectedDate,
    String? selectedTimeKey,
    String? selectedTimeFrom,
    String? selectedTimeTo,
    String? notes,
    Function(bool)? onFinish,
  }) async {
    try {
      if (!_guestController.isValidGuestSession) {
        _showErrorMessage('session_expired'.tr);
        onFinish?.call(false);
        return;
      }

      addToCartLoading.value = LoadingState.loading();

      final data = <String, dynamic>{
        'product_id': productId.toString(),
        'qty': quantity.toString(),
        'user_token': _guestController.currentGuestToken,
        'product_type': productType.name,
        'notes': notes ?? '',
      };

      // Add service-specific data if it's a service
      switch (productType) {
        case ProductType.service:
          if (selectedDate != null) data['date'] = selectedDate;
          if (selectedTimeKey != null) data['time_key'] = selectedTimeKey;
       
          break;
        case ProductType.product:
          // Products don't need additional data
          break;
      }

      addToCartLoading.value = await _cartRepository.addToCart(data);
      
      onFinish?.call(addToCartLoading.value.success);
      
      if (addToCartLoading.value.success) {
        getCartItems(true);
        // _showSuccessMessage('item_added_to_cart'.tr);
      } else {
        _showErrorMessage(addToCartLoading.value.message);
      }
    } catch (e) {
      addToCartLoading.value = LoadingState.errorWithRetry(
        message: 'error_adding_to_cart'.tr,
      );
      _showErrorMessage('error_adding_to_cart'.tr);
      onFinish?.call(false);
    }
  }

  /// Remove item from cart
  Future<void> removeFromCart(String itemId) async {
    try {
      removeFromCartLoading.value = LoadingState.loading();
      
      removeFromCartLoading.value = await _cartRepository.removeFromCart(itemId);
      
      if (removeFromCartLoading.value.success) {
        getCartItems(true);
        _showSuccessMessage('item_removed_from_cart'.tr);
      } else {
        _showErrorMessage(removeFromCartLoading.value.message);
      }
    } catch (e) {
      removeFromCartLoading.value = LoadingState.errorWithRetry(
        message: 'error_removing_from_cart'.tr,
      );
     }
  }

  /// Update item quantity
  Future<void> updateItemQuantity({
    required String itemId,
    required int productId,
    required int quantity,
    required ProductType productType,
    String? selectedDate,
    String? selectedTimeKey,
    String? selectedTimeFrom,
    String? selectedTimeTo,
    String? notes,
    Function(bool)? onFinish,
  }) async {
    if (quantity <= 0) {
      removeFromCart(itemId);
      return;
    }

    await addToCart(
      productId: productId,
      quantity: quantity,
      productType: productType,
      selectedDate: selectedDate,
      selectedTimeKey: selectedTimeKey,
      selectedTimeFrom: selectedTimeFrom,
      selectedTimeTo: selectedTimeTo,
      notes: notes,
      onFinish: onFinish,
    );
  }

  /// Clear entire cart
  Future<void> clearCart() async {
    try {
      final response = await _cartRepository.clearCart();
      
      if (response.success) {
        getCartItems(true);
        _showSuccessMessage('cart_cleared'.tr);
      } else {
        _showErrorMessage(response.message);
      }
    } catch (e) {
      _showErrorMessage('error_clearing_cart'.tr);
    }
  }

  /// Fetch cart items
  Future<void> getCartItems(bool? noLoading) async {
    try {
      if (noLoading == false) {
        cartItems.value = LoadingState.loading();
      }
      
      cartItems.value = await _cartRepository.fetchCart();
    } catch (e, stackTrace) {
      cartItems.value = LoadingState.errorNoRetry(
        message: e.toString(),
      );
      print("Error fetching cart items: $e \nStackTrace: $stackTrace");
    }
  }

  /// Get cart total
  double get cartTotal {
    return  double.parse(cartItems.value.data!.total.toString());
  }

  /// Get cart subtotal
  double? get cartSubtotal {
    return double.parse( cartItems.value.data!.subTotal  .toString());
  }

  
  /// Check if cart has items
  bool get hasItems {
    return cartCount.value > 0;
  }

  /// Show success message
  void _showSuccessMessage(String message) {
    Get.snackbar(
      'success'.tr,
      message,
      backgroundColor: AppColors.blackColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  /// Show error message
  void _showErrorMessage(String message) {
    Get.snackbar(
      'error'.tr,
      message,
      backgroundColor: AppColors.blackColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }
}

/// Product type enum for service/product distinction
enum ProductType {
  service,
  product
}
