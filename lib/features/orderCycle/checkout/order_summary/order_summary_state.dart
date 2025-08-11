 import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/loading_state.dart';

class OrderSummaryState {
  OrderSummaryState() {
    ///Initialize variables
  }

  // Payment Methods
  final Rx<LoadingState<List<dynamic>?>> paymentMethods = 
      LoadingState<List<dynamic>?>().obs;
  
   Rx<bool> isLoading = false.obs;

  // Coupon Management
  final RxBool isCouponLoading = false.obs;
  final TextEditingController couponController = TextEditingController();
  final RxBool showCouponField = false.obs;
  
  // UI States
  final RxBool isProcessingOrder = false.obs;
  final RxString selectedTimeSlot = ''.obs;
  final RxString selectedDateSlot = ''.obs;
  
  // Form validation
  final RxBool isFormValid = true.obs;
  
  /// Clear coupon field
  void clearCoupon() {
    couponController.clear();
    showCouponField.value = false;
  }
  
  /// Dispose controllers
  void dispose() {
    couponController.dispose();
  }
}
