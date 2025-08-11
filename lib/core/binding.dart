import 'package:get/get.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/controller/checkout_controller.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/repositories/order_repository.dart';
import 'package:oluxe/features/more/language_state.dart';
import 'package:oluxe/features/orderCycle/checkout/guest_address/guest_address_controller.dart'; // ✅ Add this import
import 'package:oluxe/core/repositories/address_repository.dart';
import 'package:oluxe/core/repositories/checkout_repository.dart';
import 'package:oluxe/core/repositories/home_repository.dart';
import 'package:oluxe/core/repositories/vendors_repository.dart';
import 'package:oluxe/core/repositories/cart_repository.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/helpers/device_helper.dart';
import 'package:oluxe/features/home/view/screens/home_controller.dart';
import 'package:oluxe/features/home/navigation_controller.dart';
import 'package:oluxe/core/networking/network_handler.dart';

class  Binding extends Bindings {
  @override
  void dependencies() {
    /* ───── Services (Foundation Layer) ───── */
    Get.put(NetworkHandler(), permanent: true);
    Get.put(SharedPreferencesHelper(), permanent: true);
    Get.put(DeviceHelper(), permanent: true);

    /* ───── Core Controllers (Must be first) ───── */
    // 🔥 CRITICAL: GuestUserController MUST be registered before any repository that depends on it
     
    // ✅ Register GuestAddressController after GuestUserController since it depends on it
 

    /* ───── Repositories (Second Layer) ───── */
    Get.put(HomeRepository(), permanent: true);
    Get.put(VendorsRepository(), permanent: true);
    Get.put(AddressRepository(), permanent: true);
    Get.put(CartRepository(), permanent: true);
    Get.put(OrdersRepository(), permanent: true);
         Get.put(GuestUserController(), permanent: true);
    Get.put(GuestAddressController(), permanent: true);
        Get.lazyPut(()=>LanguageState());

    // ✅ Now CheckoutRepository can safely access GuestUserController
    Get.put(CheckoutRepository(), permanent: true);

    /* ───── Business Logic Controllers (Third Layer) ───── */
    Get.put(NavigationController(), permanent: true);
    Get.put(CartController(), permanent: true);

    // ✅ CheckoutController can now safely access GuestAddressController
    Get.put(CheckoutController(), permanent: true);

    /* ───── Feature Controllers (Lazy Loading) ───── */
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
