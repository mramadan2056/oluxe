import 'package:get/get.dart';

import 'guest_address_controller.dart';

class GuestAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GuestAddressController());
  }
}
