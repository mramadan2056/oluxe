import 'package:get/get.dart';
import 'package:oluxe/core/repositories/services_repository.dart';

import 'services_controller.dart';

class HotelBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ServicesRepository(), permanent: true);
    Get.lazyPut(() => ServicesController(), fenix: true);
  }
}
