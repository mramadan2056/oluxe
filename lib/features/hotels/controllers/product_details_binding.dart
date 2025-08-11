import 'package:get/get.dart';
import 'package:oluxe/core/repositories/products_repository.dart';
import '../controllers/product_details_controller.dart';
import '../../../core/repositories/services_repository.dart';

class ProductDetailsBinding extends Bindings {
  @override
  void dependencies() {
    // Inject the repository if not already available
    Get.lazyPut<ServicesRepository>(() => ServicesRepository());
    Get.lazyPut<ProductsRepository>(() => ProductsRepository());
    
    // Inject the product details controller
    Get.lazyPut<ProductDetailsController>(
      () => ProductDetailsController(),
    );
  }
}
