import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/base/api_response.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/app_settings.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/category_model.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';

class ServicesRepository extends BaseRepository {
  Future<LoadingState<AppSettings>> getAppSettings() {
    return networkHandler.getRequest<APIResponse<AppSettings>, AppSettings>(
      endpoint: 'settings',
      create: () => APIResponse<AppSettings>(
        create: () => AppSettings(
          appName: const LocalizedString(),
          appDescription: const LocalizedString(),
          address: null,
          other: const OtherSettings(),
          social: const SocialLinks(),
          images: const AppImages(),
          contactInfo: const ContactInfo(),
          supportedCountries: const [],
          aboutApp: const {},
          appGallery: null,
          themeSections: const {},
        ),
      ),
    );
  }
  
  Future<LoadingState<List<CategoryModel>>> getCategories(int vendorId) async {
    try {
      return await networkHandler.getRequest(
        endpoint: "categories",
        create: () => APIListResponse<CategoryModel>(create: () =>  CategoryModel()
        ),
       query: {"vendor_id": vendorId.toString()},
      );
    } catch (e) {
      return LoadingState.errorWithRetry(message:   'error_loading_categories'.tr);
    }
  }

  Future<LoadingState<List<CategoryModel>>> getSubCategories(int categoryId ,int vendorId) async {
    try {
      return await networkHandler.getRequest(
        endpoint: "categories",
        create: () => APIListResponse<CategoryModel>(create: () => CategoryModel()),
        query: {"parent_category_id": categoryId.toString() , "vendor_id": vendorId.toString()},
      );
    } catch (e) {
      return LoadingState.errorWithRetry(message:  'error_loading_subcategories'.tr);
    }
  }

  Future<LoadingState<List<ProductModel>>> getProducts({
    int? page,
    int? perPage,
    String? search,
    int? category,
    int? vendorId,

  }) async {
    try {
      Map<String, String> query = {};
      if (page != null) query['page'] = page.toString();
      if (perPage != null) query['per_page'] = perPage.toString();
      if (search != null && search.isNotEmpty) query['search'] = search;
      if (category != null  ) query['category_id'] = category.toString();
      if (vendorId != null) query['vendor_id'] = vendorId.toString();
 
   return await networkHandler.getRequest(
        endpoint: "products",
        create: () => APIListResponse<ProductModel>(create: () => ProductModel()),
    query: query.isNotEmpty ? query : null,
      );
    
    } catch (e) {
      return LoadingState.errorWithRetry(message:   'error_loading_products'.tr);
    }
  }
}
