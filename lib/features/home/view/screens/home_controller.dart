import 'package:get/get.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/home_models.dart';
import 'package:oluxe/core/networking/models/vendor_model.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'package:oluxe/core/repositories/home_repository.dart';

class HomeController extends GetxController {
  final HomeRepository homeRepository = Get.find<HomeRepository>();

  var homeData = LoadingState<List<HomeData>>().obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  @override
  void onReady() {
    super.onReady();
    fetchHomeData();
  }

  void fetchHomeData() async {
    homeData.value = LoadingState.loading();
    final LoadingState<List<HomeData>> result = await homeRepository.getHomeData();
    homeData.value = result;
  }

  void refreshData() {
    fetchHomeData();
  }

  // Virtual test product for responsive design testing
  ProductModel get testProduct {
    return ProductModel(
      id: 999,
      title: 'منتج تجريبي للاختبار - Test Product',
      description: 'هذا منتج تجريبي لاختبار عرض السعر مع الخصم والتصميم المتجاوب',
      price: '1500.50',
      type: 'product',
      mainImage: 'https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg',
      images: [
        'https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg',
        'https://images.pexels.com/photos/1190297/pexels-photo-1190297.jpeg',
        'https://images.pexels.com/photos/1190296/pexels-photo-1190296.jpeg',
      ],
      offer: OfferModel(
        type: 'amount',
        offerPrice: '2500.00',
        percentage: '40.0',
        offerPercentagePrice: null,
      ),
    );
  }

  // Helper methods to get specific data from home API
  List<AdRecord> get adsData {
    if (homeData.value.data == null) return [];
    final adsSection = homeData.value.data!.firstWhereOrNull(
      (section) => section.type == 'ads',
    );
    print('adsSection: ${adsSection?.records!.first.image}');
    return adsSection?.records?.cast<AdRecord>() ?? [];
  }

  List<VendorRecord> get vendorsData {
    if (homeData.value.data == null) return [];
    final vendorsSection = homeData.value.data!.firstWhereOrNull(
      (section) => section.type == 'vendors',
    );
    return vendorsSection?.records?.cast<VendorRecord>() ?? [];
  }

  // Get all sections for dynamic rendering
  List<HomeData> get allSections {
    return homeData.value.data ?? [];
  }

  // Get section by type
  HomeData? getSectionByType(String type) {
    if (homeData.value.data == null) return null;
    return homeData.value.data!.firstWhereOrNull(
      (section) => section.type == type,
    );
  }

  // Check if section exists
  bool hasSectionType(String type) {
    return getSectionByType(type) != null;
  }

  // Loading states
  bool get isLoading => homeData.value.loading;
  bool get hasError => homeData.value.error;
  String get errorMessage => homeData.value.message;
}
