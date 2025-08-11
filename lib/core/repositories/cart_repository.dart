import 'package:get/get.dart';
import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/base/api_response.dart';
import 'package:oluxe/core/networking/base/dynamic_model.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/cart.dart';
 import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/constants/app_constants.dart';
 
class CartRepository extends BaseRepository {
  final SharedPreferencesHelper _storage = Get.find<SharedPreferencesHelper>();

  /// Get guest token
  String get guestToken {
    return _storage.getString(AppConstants.guestToken) ?? '';
  }

  /// Fetch cart items
  Future<LoadingState<Cart>> fetchCart() async {
    try {
      return await networkHandler.getRequest(
        endpoint: "cart",
        create: () => APIResponse<Cart>(create: () => Cart()),
        query: {
          "user_token": guestToken,
        },
      );
    } catch (e) {
      return LoadingState.errorWithRetry(
        message: 'error_fetching_cart'.tr,
      );
    }
  }

  /// Add item to cart with service/product type handling
  Future<LoadingState> addToCart(Map<String, dynamic> data) async {
    try {
      // Determine endpoint based on product type
      String endpoint = _getEndpointForProductType(data['product_type']);
      
      // Ensure guest token is included
      data['user_token'] = guestToken;
      
      print("Adding to cart: $data to endpoint: $endpoint");

      return await networkHandler.postRequest(
        endpoint: endpoint,
        create: () => APIDynamicResponse(create: () => DynamicModel()),
        body: data,
      );
    } catch (e) {
      return LoadingState.errorWithRetry(
        message: 'error_adding_to_cart'.tr,
      );
    }
  }

  /// Get appropriate endpoint based on product type
  String _getEndpointForProductType(String? productType) {
    switch (productType) {
      case 'service':
        return "cart/add-or-update-service";
      case 'product':
        return "cart/add-or-update-product";
      default:
        return "cart/add-or-update";
    }
  }

  /// Remove item from cart
  Future<LoadingState> removeFromCart(String itemId) async {
    try {
      return await networkHandler.deleteRequest(
        endpoint: "cart/$itemId",
        create: () => APIDynamicResponse(create: () => DynamicModel()),
        query: {
          "user_token": guestToken,
        },
      );
    } catch (e) {
      return LoadingState.errorWithRetry(
        message: 'error_removing_from_cart'.tr,
      );
    }
  }

  /// Clear cart
  Future<LoadingState> clearCart() async {
    try {
      return await networkHandler.deleteRequest(
        endpoint: "cart/clear",
        create: () => APIDynamicResponse(create: () => DynamicModel()),
        query: {
          "user_token": guestToken,
        },
      );
    } catch (e) {
      return LoadingState.errorWithRetry(
        message: 'error_clearing_cart'.tr,
      );
    }
  }
}
