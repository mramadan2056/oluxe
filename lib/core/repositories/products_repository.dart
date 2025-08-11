import 'package:get/get.dart';
import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/base/api_response.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/time_slot_models.dart';

class ProductsRepository extends BaseRepository {
  
 Future<LoadingState<List<DateSlot>>> getAvailableTimes({
    required int productId,
  }) async {
    try {
     
      
      return  await networkHandler.getRequest(
        endpoint: "products/$productId",
        create: () => APIListResponse<DateSlot>(create: () => DateSlot()),
      );;
    } catch (e) {
      return LoadingState.errorWithRetry( message:  'error_loading_time_slots'.tr);
    }
  }

 }
