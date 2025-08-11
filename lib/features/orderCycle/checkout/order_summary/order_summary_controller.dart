import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/repositories/checkout_repository.dart';
import 'package:oluxe/core/utlis.dart';

import 'order_summary_state.dart';

class OrderSummaryController extends GetxController {
  final OrderSummaryState state = OrderSummaryState();
  final CheckoutRepository checkoutRepository = Get.find();
  final GuestUserController guestUserController = Get.find();

  @override
  void onInit() {
    super.onInit();
  }

  Future<LoadingState> createOrder(Map<String, String> orderData) async {
    try {
       state.isLoading.value = true;
 update(); // Trigger UI update

      // Ensure guest token is included
      orderData['user_token'] = guestUserController.currentGuestToken;
       print("Creating order with data: $orderData");
      return await checkoutRepository.createOrder(orderData, false); // false for online payment
    } catch (e) {
      return LoadingState.errorWithRetry(message: e.toString());
    } finally {
    // Reset loading state
     state.isLoading.value = false;
    update(); // Trigger UI update
  }
    
  }

  Future<void> applyCoupon(String code) async {
    if (code.trim().isEmpty) {
      Utils.showSnackBar('please_enter_coupon_code'.tr);
      return;
    }

    // Implement coupon logic here
    Utils.showSnackBar('coupon_applied_successfully'.tr);
  }

  Future<void> removeCoupon() async {
    // Implement remove coupon logic here
    Utils.showSnackBar('coupon_removed_successfully'.tr);
  }

  bool validations() {
    if (!guestUserController.isValidGuestSession) {
      Utils.showSnackBar('session_expired'.tr);
      return false;
    }
    return true;
  }
}
