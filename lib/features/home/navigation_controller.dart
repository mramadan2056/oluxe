import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/features/home/view/widgets/home_component.dart';
import 'package:oluxe/features/more/language_state.dart';
import 'package:oluxe/features/more/more_logic.dart';
import 'package:oluxe/features/more/more_view.dart';
import 'package:oluxe/features/orderCycle/cart/cart_page.dart';
import 'package:oluxe/features/orderCycle/my_orders/my_orders_binding.dart';
import 'package:oluxe/features/orderCycle/my_orders/my_orders_logic.dart';
import 'package:oluxe/features/orderCycle/my_orders/my_orders_view.dart';

import '../../core/helpers/lang/lang_keys.dart';

class NavigationController extends GetxController {
  var selectedIndex = 0.obs;
  var currentLocale = Get.locale.obs;

  final List<Widget> screens = [
    const HomeComponent(),
    CartPage(showBackAppBar: false,),
    MyOrdersPage(), // Added MyOrdersPage here
    MorePage(),
  ];

  // Make titles reactive to language changes
  RxList<String> get titles => [
    LangKeys.home,
    LangKeys.cart,
    LangKeys.orders,
    LangKeys.more,
  ].obs;

  String get selectedTabTitle => titles[selectedIndex.value];

  @override
  void onInit() {
    super.onInit();
    // Initialize current locale
    currentLocale.value = Get.locale ?? const Locale('ar', 'SA');
    
    // Listen to locale changes using a safer approach
    ever(currentLocale, (_) {
      _refreshTitles();
    });
  }

  void _refreshTitles() {
    // Force refresh of titles when language changes
    titles.refresh();
    update();
  }

  // Method to update locale (called from MoreLogic)
  void updateLocale(Locale newLocale) {
    currentLocale.value = newLocale;
    _refreshTitles();
  }

  void changeIndex(int index) {
    selectedIndex.value = index;
    
    // If navigating to orders tab, ensure binding is initialized
    if (index == 2) {
      // Initialize MyOrdersLogic if not already registered
      if (!Get.isRegistered<MyOrdersLogic>()) {
        MyOrdersBinding().dependencies();
      }
    }
    
    if (index == 3) {
      // Initialize MoreLogic if not already registered
      if (!Get.isRegistered<MoreLogic>()) {
        Get.lazyPut(() => MoreLogic());
      }
    }
  }

  changeIndexToChatsScreen() {
    selectedIndex.value = 1;
  }

  // Method to manually refresh titles (called from MoreLogic)
  void refreshTitles() {
    _refreshTitles();
  }
}
