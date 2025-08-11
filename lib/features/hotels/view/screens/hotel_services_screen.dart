import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/loading_widget.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:oluxe/features/home/view/widgets/shimmer_components.dart';
import 'package:oluxe/features/home/view/widgets/shimmer_components.dart' as ShimmerComponents;
 import '../../../../core/constants/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../controllers/services_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/services_error_widget.dart';
import '../widgets/services_loading_widget.dart';

class HotelServicesScreen extends StatelessWidget {
  HotelServicesScreen({super.key});

  late final ServicesController controller = Get.put(ServicesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F9),
      appBar: AppBar(
        title: Text('services'.tr),
        centerTitle: true,
       
      ),
      body:  CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            _mainCategories(),
 
            _subCategories(),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            _servicesGrid(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
  
      bottomNavigationBar: _bottomCartBar(),
    );
  }

  // ---------- MAIN CATEGORIES ---------------------------------------------------
  SliverToBoxAdapter _mainCategories() => SliverToBoxAdapter(
        child: Container(
          color: Colors.white,
          child: Obx(() {
            if (controller.isCategoriesLoading) {
              return ShimmerComponents.categoriesShimmer(); // UPDATED
            }
            
            if (controller.hasCategoriesError) {
              return Container(
                height: 50,
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: ServicesErrorWidget(
                  message: controller.categoriesErrorMessage,
                  onRetry: () => controller.fetchCategories(),
                ),
              );
            }
            
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 26),
              child: _horizontalList(
                items: controller.categoriesData.map((e) => e.name ?? '').toList(),
                selectedIndex: controller.selectedCategoryIndex.value,
                onTap: (i) {
                  // Add haptic feedback
                  HapticFeedback.lightImpact();
                  controller.selectCategory(i);
                },
                selectedColor: const Color(0xFF191D23),
                unSelectedColor: Colors.white,
              ),
            );
          }),
        ),
      );

  // ---------- SUB-CATEGORIES ----------------------------------------------------
  SliverToBoxAdapter _subCategories() => SliverToBoxAdapter(
        child: Obx(() {
          if (controller.isSubCategoriesLoading) {
            return Container(
              color: Colors.white,
              child: ShimmerComponents.categoriesShimmer(), // UPDATED
            );
          }
          
          if (controller.hasSubCategoriesError) {
            return Container(
              color: Colors.white,
              height: 120,
              child: ServicesErrorWidget(
                message: controller.subCategoriesErrorMessage,
                onRetry: () => controller.fetchSubCategories(controller.selectedCategoryId.value),
              ),
            );
          }
          
          if (controller.subCategoriesData.isEmpty) {
            return const SizedBox.shrink();
          }
          
          return Container(
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 16),
            child: _horizontalList(
              items: controller.subCategoriesData.map((e) => e.name ?? '').toList(),
              selectedIndex: controller.selectedSubCategoryIndex.value,
              onTap: (i) {
                // Add haptic feedback
                HapticFeedback.lightImpact();
                controller.selectSubCategory(i);
              },
              selectedColor: const Color(0xFF191D23),
              unSelectedColor: Colors.white,
            ),
          );
        }),
      );

  // ---------- SERVICES GRID -----------------------------------------------------
  SliverToBoxAdapter _servicesGrid() => SliverToBoxAdapter(
    child: Obx(() {
      if (controller.isProductsLoading) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              // Show loading indicator with message
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.goldColor),
              ),
              const SizedBox(height: 16),
              Text(
                controller.selectedCategoryId.value == 0 
                    ? 'loading_all_products'.tr
                    : 'loading_products'.tr,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.greyTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              ShimmerComponents.productGridShimmer(),
            ],
          ),
        );
      }
      
      if (controller.hasProductsError) {
        return ServicesErrorWidget(
          message: controller.productsErrorMessage,
          onRetry: () => controller.fetchProducts(),
        );
      }
      
      if (controller.productsData.isEmpty) {
        return _emptyBox();
      }
      
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Show category info
            if (controller.selectedCategoryId.value != 0)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'found_products_count'.tr.replaceFirst('#', '${controller.productsData.length}'),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.greyTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 151 / 170,
              ),
              itemCount: controller.productsData.length,
              itemBuilder: (context, index) {
                final product = controller.productsData[index];
                return ProductCard(
                  product: product,
                  onTap: () => _handleProductTap(product),
                );
              },
            ),
          ],
        ),
      );
    }),
  );

  void _handleProductTap(ProductModel product) {
    HapticFeedback.mediumImpact();
    Get.toNamed(Routes.productDetails, arguments: product);
  
  }

  Widget _emptyBox() => Container(
        height: 300,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.greyTextColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.goldColor.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.goldColor.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  size: 48,
                  color: AppColors.goldColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                controller.selectedCategoryId.value == 0 
                    ? 'no_products_currently_available'.tr
                    : 'no_products_available'.tr,
                style: AppTextStyle.styleSize16Weight600.copyWith(
                  color: AppColors.greyTextColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                controller.selectedCategoryId.value == 0 
                    ? 'try_filtering_by_category'.tr
                    : 'try_different_category'.tr,
                style: AppTextStyle.styleSize14Weight400.copyWith(
                  color: AppColors.greyTextColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      );

  // ---------- BOTTOM CART BAR ---------------------------------------------------
Widget _bottomCartBar() {
  // Initialize the CartController
  final CartController cartController = Get.find<CartController>();
  
  return Container(
    height: 100,
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: AppColors.goldColor.withOpacity(0.1),
          blurRadius: 8,
          offset: const Offset(0, -4),
        ),
      ],
    ),
    child: Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Cart Button
          AppButton(
            height: 50,
            width: 343,
            onClick: () => {
              Get.toNamed(Routes.CART),
            },
            text: 'go_to_cart'.tr,
            isHasGradient: true,
          ),
          
          // Cart Count Badge
          Obx(() => cartController.cartCount.value > 0
              ? Positioned(
                  top: -8,
                  right: (MediaQuery.of(Get.context!).size.width - 343) / 2 - 8,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.elasticOut,
                    constraints: BoxConstraints(
                      minWidth: cartController.cartCount.value > 99 ? 32 : 24,
                      minHeight: cartController.cartCount.value > 99 ? 32 : 24,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.goldColor,
                          AppColors.goldColor.withOpacity(0.8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.goldColor.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        cartController.cartCount.value > 99 
                            ? '99+' 
                            : '${cartController.cartCount.value}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: cartController.cartCount.value > 99 ? 10 : 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
          ),
        ],
      ),
    ),
  );
}

  // ---------- HELPER METHODS ----------------------------------------------------
  Widget _horizontalList({
    required List<String> items,
    required int selectedIndex,
    required Function(int) onTap,
    required Color selectedColor,
    required Color unSelectedColor,
  }) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(items.length, (i) {
          final isSelected = i == selectedIndex;
          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onTap(i);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOutCubic,
              // Gap 8px between chips; no extra outer margin on the first item
              margin: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 8),
                // Ensure visual height ~30px regardless of text metrics
              constraints: const BoxConstraints(minHeight: 30),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: ShapeDecoration(
                color: isSelected ? selectedColor : unSelectedColor,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1,
   color: isSelected
                      ? selectedColor
                      : const Color(0xFFE7EAEE),              ),
              borderRadius: BorderRadius.circular(16),
            ),
            
              ),
              child: Text(
                items[i],
                style: TextStyle(
                   fontSize: 18.sp,
                   fontWeight: FontWeight.w400,
                  height: 1.20,
                  color: isSelected
                      ? const Color(0xFFF7F8F9)
                      : const Color(0xFF323A46),
                  ),
              ),
            ),
          );
        }),
      ),
    );
  }

  void _openCart(int count) {
    HapticFeedback.mediumImpact();
    if (count > 0) {
      Get.snackbar(
        'cart'.tr,
        'cart_items_count'.tr.replaceFirst('#', count.toString()),
        backgroundColor: AppColors.goldColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
      );
    } else {
      Get.snackbar(
        'cart'.tr,
        'cart_is_empty'.tr,
        backgroundColor: AppColors.greyTextColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
      );
    }
  }
}
