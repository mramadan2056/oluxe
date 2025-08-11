import 'dart:async';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:oluxe/core/networking/models/order_model.dart';
import 'package:oluxe/core/repositories/order_repository.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/utlis.dart';

import 'my_orders_state.dart';

class MyOrdersLogic extends GetxController with GetTickerProviderStateMixin {
  final MyOrdersState state = MyOrdersState();
  final OrdersRepository _repository = Get.find<OrdersRepository>();

  // ───────────────────────── INITIALISATION ─────────────────────────
  @override
  void onInit() {
    super.onInit();
    _initAnimations();
    _loadOrders();
  }

  // ───────────────────────── ANIMATIONS ─────────────────────────
  void _initAnimations() {
    state.fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    state.slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    state.staggerController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    state.fadeAnimation =
        CurvedAnimation(parent: state.fadeController, curve: Curves.easeOut);

    state.slideAnimation = Tween<Offset>(
      begin: const Offset(0, .3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: state.slideController, curve: Curves.elasticOut),
    );

    state.staggerAnimation = CurvedAnimation(
      parent: state.staggerController,
      curve: Curves.easeOut,
    );
  }

  // ───────────────────────── API CALLS ─────────────────────────
  Future<void> _loadOrders({bool isRefresh = false}) async {
    if (!isRefresh) {
      state.viewState.value = OrdersViewState.loading;
      state.isLoading.value = true;
    } else {
      state.isRefreshing.value = true;
      state.currentPage.value = 1;
    }

    try {
      final res = await _repository.getOrders(
       
      );

      if (res.success && res.data != null) {
        final List<OrderData> data = res.data!;
        if (data.isEmpty && state.currentPage.value == 1) {
          state.viewState.value = OrdersViewState.empty;
        } else {
          state.viewState.value = OrdersViewState.loaded;
          if (isRefresh) {
            state.orders.assignAll(data);
          } else if (state.currentPage.value == 1) {
            state.orders.assignAll(data);
          } else {
            state.orders.addAll(data);
          }
          state.hasMoreData.value = data.length >= 20;
      //    state.applyFilters(); // keep filters in sync
          _runStagger();
        }
      } else {
        _handleError(res.message ?? 'failed_to_load_orders'.tr);
      }
    } catch (e) {
      _handleError(e.toString());
    } finally {
      state.isLoading.value = false;
      state.isRefreshing.value = false;
      state.fadeController.forward();
      state.slideController.forward();
    }
  }

  Future<void> refreshOrders() => _loadOrders(isRefresh: true);

  Future<void> loadMoreOrders() async {
    if (state.isLoadingMore.value || !state.hasMoreData.value) return;
    state.isLoadingMore.value = true;
    state.currentPage.value++;

    try {
      final res = await _repository.getOrders(
      
      );

      if (res.success && res.data != null && res.data!.isNotEmpty) {
        state.orders.addAll(res.data!);
        state.hasMoreData.value = res.data!.length >= 20;
       } else {
        state.hasMoreData.value = false;
      }
    } catch (_) {
      state.currentPage.value--;
      Utils.showSnackBar('error_loading_more_orders'.tr);
    } finally {
      state.isLoadingMore.value = false;
    }
  }

  // ───────────────────────── FILTER & SEARCH ─────────────────────────
  void filterByStatus(OrderStatus? status) {
    state.selectedStatus.value = status;
  }

  void toggleFilters() => state.showFilters.toggle();

  void clearAllFilters() => state.clearFilters();

  void searchOrders(String q) => state.searchQuery.value = q;

  // ───────────────────────── NAVIGATION ─────────────────────────
  void navigateToOrderDetails(OrderData order) {
                  Get.toNamed(Routes.SUCCESS_PAYMENT ,arguments: order);

   }

  // ───────────────────────── RE-ORDER ─────────────────────────
  // Future<void> reorderOrder(OrderData order) async {
  //   try {
  //     showCustomLoadingDialog();
  //     // final res = await _repository.reorder(orderId: order.id!);
  //     Get.back();

  //     if (res.success) {
  //       Utils.showSnackBar('order_reordered_successfully'.tr);
  //     } else {
  //       Utils.showSnackBar(res.message ?? 'failed_to_reorder'.tr);
  //     }
  //   } catch (_) {
  //     Get.back();
  //     Utils.showSnackBar('error_reordering'.tr);
  //   }
  // }

  // ───────────────────────── HELPERS ─────────────────────────
  void _runStagger() {
    state.staggerController.reset();
    state.staggerController.forward();
  }

  void _handleError(String message) {
    state.viewState.value = OrdersViewState.error;
    state.errorMessage.value = message;
  }

  @override
  void onClose() {
    state.fadeController.dispose();
    state.slideController.dispose();
    state.staggerController.dispose();
    state.dispose();
    super.onClose();
  }
}
