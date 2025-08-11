 import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/order_model.dart';

enum OrdersViewState { loading, loaded, empty, error }

class MyOrdersState {
  // DATA
  final RxList<OrderData> orders = <OrderData>[].obs;
  final RxList<OrderData> filteredOrders = <OrderData>[].obs;

  // VIEW STATE
  final Rx<OrdersViewState> viewState = OrdersViewState.loading.obs;
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  final RxString errorMessage = ''.obs;

  // PAGINATION
  final RxInt currentPage = 1.obs;
  final RxBool hasMoreData = true.obs;
  final RxBool isLoadingMore = false.obs;

  // FILTERS
  final Rx<OrderStatus?> selectedStatus = Rx<OrderStatus?>(null);
  final RxBool showFilters = false.obs;

  // SEARCH
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  // ANIMATIONS
  late AnimationController fadeController;
  late AnimationController slideController;
  late AnimationController staggerController;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> staggerAnimation;

  MyOrdersState() {
    _initListeners();
  }

  // ───────────────────────── LISTENERS ─────────────────────────
  void _initListeners() {
    searchController.addListener(() => searchQuery.value = searchController.text);
   }

   // ───────────────────────── UTILITIES ─────────────────────────
  void clearFilters() {
    selectedStatus.value = null;
    searchController.clear();
    searchQuery.value = '';
  }

  void dispose() {
    searchController.dispose();
  }
}
