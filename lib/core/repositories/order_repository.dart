
 
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/order_model.dart';
 import '../networking/base/api_response.dart';
 

class OrdersRepository extends BaseRepository{
   final SharedPreferencesHelper _storage = Get.find<SharedPreferencesHelper>();

  /// Get guest token
  String get guestToken {
    return _storage.getString(AppConstants.guestToken) ?? '';
  }

  Future<LoadingState<List<OrderData>?>> getOrders() async{
    return networkHandler.getRequest(
        endpoint: "orders",
    query: {
          "user_token": guestToken,
        },
      create: ()=> APIListResponse<OrderData>(create: ()=> OrderData()),
    );
  }

 


}