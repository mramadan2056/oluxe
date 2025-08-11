import 'package:get/get.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/category_model.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/repositories/services_repository.dart';
import 'package:oluxe/core/networking/models/home_models.dart';

class ServicesController extends GetxController {
  final ServicesRepository _repo = Get.find<ServicesRepository>();

  // API states
  final categories     = LoadingState<List<CategoryModel>>().obs;
  final subCategories  = LoadingState<List<CategoryModel>>().obs;
  final products       = LoadingState<List<ProductModel>>().obs;

  // Selection states
  final selectedVendor           = 0.obs;          // set this from outside
  final selectedCategoryIndex    = 0.obs;
  final selectedSubCategoryIndex = 0.obs;
  final selectedCategoryId       = 0.obs;
  final selectedSubCategoryId    = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    if (Get.arguments != null) {
      selectedVendor.value = Get.arguments.id
      ;
    }
    print('selectedVendor: ${selectedVendor.value}');
  }

  /* ─────────────── categories & sub-categories ─────────────── */

  Future<void> fetchCategories() async {
    categories.value = LoadingState.loading();
    categories.value = await _repo.getCategories(selectedVendor.value);

    // auto-select first category
    if (categoriesData.isNotEmpty) {
      _selectCategoryInternal(0, triggerFetch: false);
      // await fetchSubCategories(selectedCategoryId.value);
      await fetchProducts();
    }
  }

  Future<void> fetchSubCategories(int categoryId) async {
    subCategories.value = LoadingState.loading();
    subCategories.value = await _repo.getSubCategories(categoryId, selectedVendor.value);

    // reset sub-category selection
    if (subCategoriesData.isNotEmpty) {
      selectedSubCategoryIndex.value = 0;
      selectedSubCategoryId.value = subCategoriesData.first.id ?? 0;
    } else {
      selectedSubCategoryIndex.value = 0;
      selectedSubCategoryId.value = 0;
    }
    
    // Always fetch products after sub-categories are loaded
    await fetchProducts();
  }

  /* ───────────────────── products ───────────────────── */

  Future<void> fetchProducts() async {
    products.value = LoadingState.loading();
    
    // Determine which category to use for fetching products
    int categoryToUse;
    if (selectedCategoryId.value == 0) {
      // "All" is selected - use 0 to get all products
      categoryToUse = 0;
    } else if (selectedSubCategoryId.value != 0) {
      // Sub-category is selected
      categoryToUse = selectedSubCategoryId.value;
    } else {
      // Main category is selected
      categoryToUse = selectedCategoryId.value;
    }
    
    products.value = await _repo.getProducts(
      category: categoryToUse,
      page: 1,
      perPage: 20,
      vendorId: selectedVendor.value,
    );
  }

  /* ───────── user interactions ───────── */

  void selectCategory(int index) async {
    selectedCategoryIndex.value = index;

    // The category the user just tapped
    final cat = categories.value.data![index];
    selectedCategoryId.value = cat.id ?? 0;

    // ── NEW: if "All" is selected clear sub-categories immediately ──
    if (selectedCategoryId.value == 0) {
      // Clear sub-categories and reset selection
      subCategories.value = LoadingState.success([]);
      selectedSubCategoryIndex.value = 0;
      selectedSubCategoryId.value = 0;
      
      // Force refresh products for "All" category
      await fetchProducts();
    } else {
      // keep existing flow for normal categories
      await fetchSubCategories(selectedCategoryId.value);
      // Products will be fetched after sub-categories are loaded
    }
  }

  void selectSubCategory(int index) async {
    selectedSubCategoryIndex.value = index;
    selectedSubCategoryId.value = subCategoriesData[index].id ?? 0;
    await fetchProducts();
  }

  void refreshData() async {
    await fetchCategories();
  }

  /* ───────── helpers ───────── */

  void _selectCategoryInternal(int index, {bool triggerFetch = true}) async {
    selectedCategoryIndex.value = index;
    final category = categoriesData[index];
    selectedCategoryId.value = category.id ?? 0;

    // clear sub-category when category changes
    selectedSubCategoryIndex.value = 0;
    selectedSubCategoryId.value = 0;

    if (triggerFetch) {
      await fetchSubCategories(selectedCategoryId.value);
    }
  }

  List<CategoryModel>  get categoriesData    => categories.value.data ?? [];
  List<CategoryModel>  get subCategoriesData => subCategories.value.data ?? [];
  List<ProductModel>   get productsData      => products.value.data ?? [];

  bool get isCategoriesLoading    => categories.value.loading;
  bool get isSubCategoriesLoading => subCategories.value.loading;
  bool get isProductsLoading      => products.value.loading;

  bool get hasCategoriesError    => categories.value.error;
  bool get hasSubCategoriesError => subCategories.value.error;
  bool get hasProductsError      => products.value.error;

  String get categoriesErrorMessage    => categories.value.message;
  String get subCategoriesErrorMessage => subCategories.value.message;
  String get productsErrorMessage      => products.value.message;
}
