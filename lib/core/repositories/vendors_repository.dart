import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/models/vendor_model.dart';

import '../networking/loading_state.dart';


class VendorsRepository extends BaseRepository {
  Future<LoadingState<List<VendorModel>>> getVendors({
    int? page,
    int? perPage,
    String? search,
  }) async {
    Map<String, String> query = {};
    if (page != null) query['page'] = page.toString();
    if (perPage != null) query['per_page'] = perPage.toString();
    if (search != null && search.isNotEmpty) query['search'] = search;

    return networkHandler.getRequest(
      endpoint: "vendors",
      create: () => VendorModel(),
      query: query.isNotEmpty ? query : null,
    );
  }
 

  Future<LoadingState<VendorModel>> getVendorDetails(int vendorId) async {
    return networkHandler.getRequest(
      endpoint: "vendors/$vendorId",
      create: () => VendorModel(),
    ).then((result) {
      if (result.data != null && result.data!.isNotEmpty) {
        return LoadingState.success(result.data!.first);
      } else {
        return LoadingState.errorNoRetry(message:  result.message);
      }
    });
  }
}
