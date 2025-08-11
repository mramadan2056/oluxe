import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/repositories/checkout_repository.dart';
import 'package:oluxe/core/networking/models/order_model.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/utlis.dart';
import 'package:oluxe/features/orderCycle/checkout/guest_address/guest_address_controller.dart';

class CheckoutController extends GetxController {
  final CheckoutRepository _checkoutRepository = Get.find<CheckoutRepository>();
  final GuestUserController _guestController = Get.find<GuestUserController>();
  final CartController _cartController = Get.find<CartController>();
  final GuestAddressController _guestAddressController = Get.find<GuestAddressController>();

  // Checkout States
  var checkoutLoading = LoadingState().obs;
  var couponLoading = LoadingState().obs;
  var orderData = Rxn<OrderData>();

  // Form Data
  var selectedPaymentMethod = 'online'.obs;
  var couponCode = ''.obs;
  var orderNotes = ''.obs;
  var appliedDiscount = 0.0.obs;

  // Validation
  var isFormValid = false.obs;

  @override
  void onInit() {
    super.onInit();
    _setupValidation();
  }

  /// Setup form validation
  void _setupValidation() {
    ever(selectedPaymentMethod, (_) => _validateForm());
    ever(couponCode, (_) => _validateForm());
  }

  /// Validate checkout form
  void _validateForm() {
    isFormValid.value = _guestController.isValidGuestSession &&
                       selectedPaymentMethod.value.isNotEmpty &&
                       _guestAddressController.isFormValid.value;
  }

  /// Create order with guest data
  Future<void> checkout(Function(bool success, OrderData? response) onFinish) async {
    try {
      if (!_validateCheckoutData()) {
        onFinish(false, null);
        return;
      }

      checkoutLoading.value = LoadingState.loading();

      final orderData = _buildOrderData();
      final response = await _checkoutRepository.createOrder(orderData, false);

      checkoutLoading.value = response;

      if (response.success) {
        this.orderData.value = response.data;
        _showSuccessMessage('order_created_successfully'.tr);
        onFinish(true, response.data);
      } else {
        _showErrorMessage(response.message ?? 'checkout_failed'.tr);
        onFinish(false, null);
      }
    } catch (e) {
      checkoutLoading.value = LoadingState.errorWithRetry(
        message: 'checkout_error'.tr,
      );
      _showErrorMessage('checkout_error'.tr);
      onFinish(false, null);
    }
  }

  /// Build order data from guest information
  Map<String, String> _buildOrderData() {
    final guestAddress = _guestAddressController.buildGuestAddress();
    
    return {
      'user_token': _guestController.currentGuestToken,
      'name': guestAddress.name ?? '',
      'mobile': guestAddress.phone ?? '',
      'email': guestAddress.email ?? '',
      'address[state]': _guestController.selectedCountry.value?.name ?? 'Kuwait',
      'address[block]': guestAddress.flat ?? '',
      'address[street]': guestAddress.street ?? '',
      'address[address]': guestAddress.building ?? '',
      'address[room_number]': guestAddress.flat ?? '',
      'payment_method': selectedPaymentMethod.value,
      'coupon_code': couponCode.value,
      'notes': orderNotes.value,
      'cart_total': _cartController.cartTotal.toString(),
      'cart_items': _cartController.cartCount.toString(),
    };
  }

  /// Validate checkout data
  bool _validateCheckoutData() {
    if (!_guestController.isValidGuestSession) {
      _showErrorMessage('session_expired'.tr);
      return false;
    }

    if (!_guestAddressController.validateAll()) {
      _showErrorMessage('please_complete_address_info'.tr);
      return false;
    }

    if (!_cartController.hasItems) {
      _showErrorMessage('cart_is_empty'.tr);
      return false;
    }

    if (selectedPaymentMethod.value.isEmpty) {
      _showErrorMessage('please_select_payment_method'.tr);
      return false;
    }

    return true;
  }

  /// Apply coupon code using the correct API endpoint
  Future<void> checkCoupon() async {
    if (couponCode.value.trim().isEmpty) {
      _showErrorMessage('please_enter_coupon_code'.tr);
      return;
    }

    try {
      couponLoading.value = LoadingState.loading();

      // Use the correct endpoint: "coupons/check_coupon"
      final response = await _checkoutRepository.checkCoupon(couponCode.value.trim());

      couponLoading.value = response;

      if (response.success) {
        // Parse discount amount from response
        appliedDiscount.value = _parseDiscountAmount(response.data);
        _showSuccessMessage('coupon_applied_successfully'.tr);
        
        // Refresh cart to get updated totals
        _cartController.getCartItems(true);
      } else {
        appliedDiscount.value = 0.0;
        couponCode.value = ''; // Clear invalid coupon
        _showErrorMessage(response.message ?? 'invalid_coupon_code'.tr);
      }
    } catch (e) {
      couponLoading.value = LoadingState.errorWithRetry(
        message: 'error_applying_coupon'.tr,
      );
      appliedDiscount.value = 0.0;
      couponCode.value = ''; // Clear on error
      _showErrorMessage('error_applying_coupon'.tr);
    }
  }

  /// Remove applied coupon using the correct API endpoint
  Future<void> removeCoupon() async {
    try {
      couponLoading.value = LoadingState.loading();

      // Use the correct endpoint: "cart/remove-condition/coupon_discount"
      final response = await _checkoutRepository.removeCoupon();

      couponLoading.value = response;

      if (response.success) {
        couponCode.value = '';
        appliedDiscount.value = 0.0;
        _showSuccessMessage('coupon_removed_successfully'.tr);
        
        // Refresh cart to get updated totals
        _cartController.getCartItems(true);
      } else {
        _showErrorMessage(response.message ?? 'error_removing_coupon'.tr);
      }
    } catch (e) {
      couponLoading.value = LoadingState.errorWithRetry(
        message: 'error_removing_coupon'.tr,
      );
      _showErrorMessage('error_removing_coupon'.tr);
    }
  }

  /// Parse discount amount from API response
  double _parseDiscountAmount(dynamic data) {
    try {
      if (data is Map<String, dynamic>) {
        // Try different possible keys for discount amount
        return double.tryParse(data['discount_amount']?.toString() ?? 
                              data['discount']?.toString() ?? 
                              data['amount']?.toString() ?? '0') ?? 0.0;
      }
      return 0.0;
    } catch (e) {
      return 0.0;
    }
  }

  /// Set payment method
  void setPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }

  /// Set coupon code
  void setCouponCode(String code) {
    couponCode.value = code.trim();
  }

  /// Set order notes
  void setOrderNotes(String notes) {
    orderNotes.value = notes.trim();
  }

  /// Get cart summary for display
  Map<String, dynamic> getCartSummary() {
    final subtotal = _cartController.cartSubtotal ?? 0.0;
    final discount = appliedDiscount.value;
    final total = _cartController.cartTotal;

    return {
      'subtotal': subtotal,
      'discount': discount,
      'total': total,
      'items_count': _cartController.cartCount.value,
      'has_discount': discount > 0,
    };
  }

  /// Check if coupon is applied
  bool get hasCouponApplied => couponCode.value.isNotEmpty && appliedDiscount.value > 0;

  /// Get formatted total with currency
  String get formattedTotal {
    final total = _cartController.cartTotal;
    return '${total.toStringAsFixed(1)} ${'kwd'.tr}';
  }

  /// Get formatted subtotal with currency
  String get formattedSubtotal {
    final subtotal = _cartController.cartSubtotal ?? 0.0;
    return '${subtotal.toStringAsFixed(1)} ${'kwd'.tr}';
  }

  /// Get formatted discount with currency
  String get formattedDiscount {
    return '${appliedDiscount.value.toStringAsFixed(1)} ${'kwd'.tr}';
  }

  /// Reset checkout data
  void resetCheckout() {
    selectedPaymentMethod.value = 'online';
    couponCode.value = '';
    orderNotes.value = '';
    appliedDiscount.value = 0.0;
    orderData.value = null;
    checkoutLoading.value = LoadingState();
    couponLoading.value = LoadingState();
  }

  /// Retry checkout
  Future<void> retryCheckout(Function(bool success, OrderData? response) onFinish) async {
    await checkout(onFinish);
  }

  /// Show success message
  void _showSuccessMessage(String message) {
    Get.snackbar(
      'success'.tr,
      message,
      backgroundColor: AppColors.goldColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
      margin: EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  /// Show error message
  void _showErrorMessage(String message) {
    Get.snackbar(
      'error'.tr,
      message,
      backgroundColor: AppColors.errorColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
      margin: EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  /// Debug method
  void debugPrintCheckoutState() {
    print('=== Checkout Controller State ===');
    print('Payment Method: ${selectedPaymentMethod.value}');
    print('Coupon Code: ${couponCode.value}');
    print('Applied Discount: ${appliedDiscount.value}');
    print('Order Notes: ${orderNotes.value}');
    print('Form Valid: ${isFormValid.value}');
    print('Cart Total: ${_cartController.cartTotal}');
    print('Cart Items: ${_cartController.cartCount.value}');
    print('Guest Token: ${_guestController.currentGuestToken.substring(0, 10)}...');
    print('================================');
  }
}
