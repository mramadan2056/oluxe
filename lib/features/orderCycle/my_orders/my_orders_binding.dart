import 'package:get/get.dart';

import 'my_orders_logic.dart';

class MyOrdersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyOrdersLogic());
  }
}
