import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/widgets/webview_payment_page.dart';
import 'package:oluxe/features/home/view/screens/main_navigation_screen.dart';
import 'package:oluxe/features/hotels/controllers/hotel_bindings.dart';
import 'package:oluxe/features/hotels/controllers/product_details_binding.dart';
import 'package:oluxe/features/hotels/view/screens/hotel_details_screen.dart';
import 'package:oluxe/features/hotels/view/screens/service_details_screen.dart';
import 'package:oluxe/features/more/pages/about_app.dart';
import 'package:oluxe/features/more/pages/contact_us.dart';
import 'package:oluxe/features/more/pages/faq_page.dart';
import 'package:oluxe/features/onboarding/view/screens/onboarding_screen.dart';
import 'package:oluxe/features/onboarding/view/screens/splash_screen.dart';
import 'package:oluxe/features/orderCycle/cart/cart_page.dart';
import 'package:oluxe/features/orderCycle/checkout/guest_address/guest_address_binding.dart';
import 'package:oluxe/features/orderCycle/checkout/guest_address/guest_address_page.dart';
import 'package:oluxe/features/orderCycle/checkout/order_summary/order_summary_binding.dart';
import 'package:oluxe/features/orderCycle/checkout/order_summary/order_summary_page.dart';
import 'package:oluxe/features/orderCycle/checkout/success_payment/success_payment_binding.dart';
import 'package:oluxe/features/orderCycle/checkout/success_payment/success_payment_page.dart';

import '../../features/hotels/view/screens/hotel_services_screen.dart';

part 'app_routes.dart';

class AppPages {
  static const initial = Routes.splashScreen;

  static final routes = [
    GetPage(
      name: Routes.splashScreen,
      page: () => const SplashScreen(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: Routes.onboardingScreen,
      page: () => const OnboardingScreen(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: Routes.hotelDetailsScreen,
      page: () => HotelDetailsScreen(),
      transition: Transition.cupertino,
    ),
       GetPage(
      name: Routes.hotelServicesScreen,
      page: () =>   HotelServicesScreen(),
      binding:  HotelBindings(), 
      transition: Transition.cupertino,
    ),
     GetPage(
      name: Routes.productDetails,
      page: () => ProductDetailsScreen(),
      binding: ProductDetailsBinding(),
    ),
      GetPage(
      name: Routes.CART,
      page: () => CartPage(),
       transition: Transition.cupertino,
    ),
        GetPage(
      name: Routes.ORDER_SUMMARY,
      page: () => OrderSummaryPage(),
      binding: OrderSummaryBinding(),
      transition: Transition.cupertino,
    ),
            GetPage(
      name: Routes.SUCCESS_PAYMENT,
      page: () => SuccessPaymentPage(),
      binding: SuccessPaymentBinding(),
      transition: Transition.cupertino,
    ),
        GetPage(
      name: Routes.WEBVIEW_PAYMENT,
      page: () => WebviewPaymentPage(),
      transition: Transition.cupertino,
    ),
     GetPage(
      name: Routes.GUEST_ADDRESS,
      page: () => GuestAddressPage(),
      binding: GuestAddressBinding(),
      transition: Transition.cupertino,
    ),
    GetPage(
        name: Routes.mainNavigationScreen,
        page: () => MainNavigationScreen(),
        transition: Transition.cupertino,
        bindings: [HotelBindings()]),
        // More Section Pages
    GetPage(
      name: Routes.ABOUT_APP,
      page: () => const AboutAppPage(),
      transition: Transition.cupertino,
     ),

    GetPage(
      name: Routes.FAQ,
      page: () => const FAQPage(),
      transition: Transition.cupertino,
     ),

    GetPage(
      name: Routes.CONTACT_US,
      page: () =>   ContactUsPage(),
      transition: Transition.cupertino,
 
    ),
  ];
}
