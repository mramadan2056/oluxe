import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/payment.dart';
import '../networking/base/api_response.dart';
import '../networking/base/dynamic_model.dart';
 
class CheckoutRepository extends BaseRepository {
  final GuestUserController guestUserController = Get.find();
    final SharedPreferencesHelper _storage = Get.find<SharedPreferencesHelper>();

  String get guestToken {
    return _storage.getString(AppConstants.guestToken) ?? '';
  }

  Future<LoadingState<dynamic?>> createOrder(Map<String, String> data, bool isCash) async {
    // Clean data and ensure guest token is included
    data.removeWhere((key, value) => value.isEmpty);
    data['user_token'] = guestToken;
    
   
      return networkHandler.postRequest(
        endpoint: "orders/checkout",
        create: () => APIResponse<Payment>(create: () => Payment()),
        body: FormData(data),
      );
  
  }


  Future<LoadingState> checkCoupon(String? coupon) async{
    return networkHandler.postRequest(
        endpoint: "coupons/check_coupon",
        create: ()=> APIDynamicResponse(create: ()=> DynamicModel()),
        body: {
          "user_token": guestToken,
          if (coupon != null) "code": coupon,
        }
    );
  }

  Future<LoadingState> removeCoupon() async{
    return networkHandler.postRequest(
        endpoint: "cart/remove-condition/coupon_discount",
        create: ()=> APIDynamicResponse(create: ()=> DynamicModel()),
        body: {
          "user_token": guestToken,
        }
    );
  }
}
