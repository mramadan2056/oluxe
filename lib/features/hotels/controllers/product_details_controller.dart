import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/repositories/products_repository.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/utlis.dart';
import '../../../core/networking/loading_state.dart';
import '../../../core/networking/models/service_product_model.dart';
import '../../../core/networking/models/time_slot_models.dart';
import '../../../core/constants/app_colors.dart';

class ProductDetailsController extends GetxController {
  final ProductsRepository _productsRepository = Get.find<ProductsRepository>();
  
  // Product data
  late ProductModel product;
  
  // API states with proper error handling
  final timeSlots = LoadingState<List<DateSlot>>().obs;
  final addToCartState = LoadingState<bool>().obs;
  
  // Selection states
  final selectedDateIndex = (-1).obs;
  final selectedTimeIndex = (-1).obs;
  
  // Notes functionality
  final notesController = TextEditingController();
  final notesCharCount = 0.obs;
  final maxNotesLength = 150;

  // Loading states
  final isInitializing = true.obs;
  final isRefreshing = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeProduct();
    _setupNotesListener();
    
    if (product.isService == true) {
      fetchTimeSlots();
    } else {
      isInitializing.value = false;
    }
  }

  @override
  void onClose() {
    notesController.dispose();
    super.onClose();
  }

  /// Initialize product from arguments with validation
  void _initializeProduct() {
    try {
      final arguments = Get.arguments;
      if (arguments is ProductModel) {
        product = arguments;
      } else {
        throw Exception('Invalid product data');
      }
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        'invalid_product_data'.tr,
        backgroundColor: AppColors.errorColor,
        colorText: AppColors.whiteColor,
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    }
  }

  /// Setup notes text field listener
  void _setupNotesListener() {
    notesController.addListener(() {
      notesCharCount.value = notesController.text.length;
    });
  }

  /// Fetch available time slots for services
  Future<void> fetchTimeSlots() async {
    try {
      timeSlots.value = LoadingState.loading();
      
      final result = await _productsRepository.getAvailableTimes(
        productId: product.id ?? 0,
      );
      
      timeSlots.value = result;
      
      if (result.error) {
        _showErrorSnackbar(result.message);
      }
    } catch (e) {
      timeSlots.value = LoadingState.errorWithRetry(
        message: 'error_loading_time_slots'.tr,
      );
      _showErrorSnackbar('error_loading_time_slots'.tr);
    } finally {
      isInitializing.value = false;
    }
  }

  /// Retry fetching time slots
  Future<void> retryFetchTimeSlots() async {
    if (product.isService == true) {
      await fetchTimeSlots();
    }
  }

  /// Refresh time slots
  Future<void> refreshTimeSlots() async {
    if (product.isService == true) {
      isRefreshing.value = true;
      await fetchTimeSlots();
      isRefreshing.value = false;
    }
  }

  /// Select date and reset time selection
  void selectDate(int index) {
    if (index >= 0 && index < availableDates.length) {
      selectedDateIndex.value = index;
      selectedTimeIndex.value = -1; // Reset time selection
      
      // Auto-select first available time if exists
      final selectedDate = availableDates[index];
      if (selectedDate.times?.isNotEmpty == true) {
        selectedTimeIndex.value = 0;
      }
      
      HapticFeedback.selectionClick();
    }
  }

  /// Select time slot
  void selectTime(int timeIndex) {
    if (selectedDateIndex.value >= 0 && 
        timeIndex >= 0 && 
        timeIndex < (selectedDate?.times?.length ?? 0)) {
      selectedTimeIndex.value = timeIndex;
      HapticFeedback.selectionClick();
    }
  }

  /// Enhanced Add to Cart with proper date and time_key formatting
  Future<void> addToCart() async {
    try {
      // Get cart controller instance
      final cartController = Get.find<CartController>();
      print("Adding product to cart: ${product.id}, isService: ${product.type}");
   
       if (product.type != 'product' && 
          (selectedDateIndex.value == -1 || selectedTimeIndex.value == -1)) {

        Get.snackbar(
          'error'.tr,
          'please_select_date_and_time'.tr,
          backgroundColor: AppColors.errorColor,
          colorText: AppColors.whiteColor,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      addToCartState.value = LoadingState.loading();

      // Prepare cart data with proper formatting
      final cartData = <String, dynamic>{
        'product_id': product.id.toString(),
        'qty': '1',
        'notes': notesController.text.trim(),
      };

      // Add service-specific data with proper key formatting
      if (product.isService == true && selectedDate != null && selectedTime != null) {
        // Format date as YYYY-MM-DD (e.g., "2025-07-04")
        cartData['date'] = _formatDateForCart(selectedDate!.date);
        
        // Format time_key as HH:MM (e.g., "01:00")
        cartData['time_key'] = _formatTimeKeyForCart(selectedTime!.key);
           
      }

      // Add to cart using CartController
      await cartController.addToCart(
     quantity: 1,
        productId: product.id ?? 0,
        productType: product.isService == true ? ProductType.service : ProductType.product,
        selectedDate:product.isService == false ? null : _formatDateForCart(selectedDate!.date),
        selectedTimeKey: product.isService == false ? null :_formatTimeKeyForCart(selectedTime!.key),
        onFinish: (success) {
          if (success) {
            addToCartState.value = LoadingState.success(true);
            Get.back();
            Utils.showSnackBar(
            'item_added_to_cart_successfully'.tr,
            );
           } else {
            addToCartState.value = LoadingState.errorWithRetry(
              message: 'error_adding_to_cart'.tr,
            );
          }
        },
      );
      
    } catch (e ,stackTrace) {
      print("Error adding to cart: $e \n$stackTrace");
      addToCartState.value = LoadingState.errorWithRetry(
        message: 'error_adding_to_cart'.tr,
      );
      _showErrorSnackbar('error_adding_to_cart'.tr); 
    }
  }

  /// Format date for cart API (YYYY-MM-DD format)
  String _formatDateForCart(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return DateTime.now().toString().split(' ')[0]; // Default to today
    }
    
    try {
      // If dateString is already in YYYY-MM-DD format, return as is
      if (RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(dateString)) {
        return dateString;
      }
      
      // Try to parse different date formats and convert to YYYY-MM-DD
      DateTime parsedDate;
      
      // Try parsing common formats
      if (dateString.contains('/')) {
        // Handle DD/MM/YYYY or MM/DD/YYYY formats
        final parts = dateString.split('/');
        if (parts.length == 3) {
          // Assume DD/MM/YYYY format (adjust as needed)
          parsedDate = DateTime(
            int.parse(parts[2]), // year
            int.parse(parts[1]), // month
            int.parse(parts[0]), // day
          );
        } else {
          parsedDate = DateTime.now();
        }
      } else {
        // Try to parse as is or default to today
        parsedDate = DateTime.tryParse(dateString) ?? DateTime.now();
      }
      
      // Return in YYYY-MM-DD format
      return "${parsedDate.year.toString().padLeft(4, '0')}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}";
      
    } catch (e) {
      print("Error formatting date: $e");
      return DateTime.now().toString().split(' ')[0]; // Default to today
    }
  }

  /// Format time key for cart API (HH:MM format)
  String _formatTimeKeyForCart(String? timeKey) {
    if (timeKey == null || timeKey.isEmpty) {
      return "01:00"; // Default time
    }
    
    try {
      // If timeKey is already in HH:MM format, return as is
      if (RegExp(r'^\d{2}:\d{2}$').hasMatch(timeKey)) {
        return timeKey;
      }
      
      // Extract time from various formats
      String cleanTimeKey = timeKey.toLowerCase();
      
      // Remove common suffixes
      cleanTimeKey = cleanTimeKey
          .replaceAll('am', '')
          .replaceAll('pm', '')
          .replaceAll('ص', '')
          .replaceAll('م', '')
          .trim();
      
      // Handle different time formats
      if (cleanTimeKey.contains(':')) {
        final parts = cleanTimeKey.split(':');
        if (parts.length >= 2) {
          int hour = int.tryParse(parts[0]) ?? 1;
          int minute = int.tryParse(parts[1]) ?? 0;
          
          // Ensure valid time range
          hour = hour.clamp(0, 23);
          minute = minute.clamp(0, 59);
          
          return "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";
        }
      }
      
      // If no colon, assume it's just hour
      int hour = int.tryParse(cleanTimeKey) ?? 1;
      hour = hour.clamp(0, 23);
      
      return "${hour.toString().padLeft(2, '0')}:00";
      
    } catch (e) {
      print("Error formatting time key: $e");
      return "01:00"; // Default time
    }
  }

  /// Show enhanced success dialog with cart navigation
  void _showSuccessDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.goldColor, size: 24),
            SizedBox(width: 8),
            Text('success'.tr, style: TextStyle(color: AppColors.textPrimary)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'item_added_to_cart_successfully'.tr,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            if (product.isService == true && selectedDate != null) ...[
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.goldColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'booking_details'.tr,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      selectedDateTimeText,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Date: ${_formatDateForCart(selectedDate?.date)}',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      'Time: ${_formatTimeKeyForCart(selectedTime?.key)}',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('continue_shopping'.tr),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back(); // Close dialog
            Get.toNamed(Routes.CART); // Navigate to cart
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.goldColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text('go_to_cart'.tr),
          ),
        ],
      ),
    );
  }

  /// Show error snackbar
  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'error'.tr,
      message,
      backgroundColor: AppColors.errorColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }

  /// Quick add to cart without dialog (for repeated actions)
  Future<void> quickAddToCart() async {
    try {
      final cartController = Get.find<CartController>();
      
  

    
      await cartController.addToCart(
        quantity: 1,
        productId: product.id ?? 0,
        productType: product.isService == true ? ProductType.service : ProductType.product,
        onFinish: (success) {
          if (success) {
            HapticFeedback.lightImpact();
            Get.snackbar(
              'success'.tr,
              'item_added_to_cart'.tr,
              backgroundColor: AppColors.blackColor,
              colorText: AppColors.whiteColor,
              snackPosition: SnackPosition.BOTTOM,
              duration: const Duration(seconds: 1),
            );
          }
          
        },
      );
    } catch (e) {
     }
  }

  // Getters
  List<DateSlot> get availableDates => timeSlots.value.data ?? [];
  bool get isLoadingTimeSlots => timeSlots.value.loading;
  bool get hasTimeSlotsError => timeSlots.value.error;
  String get timeSlotsErrorMessage => timeSlots.value.message;
  bool get isAddingToCart => addToCartState.value.loading;

  DateSlot? get selectedDate {
    if (selectedDateIndex.value >= 0 && selectedDateIndex.value < availableDates.length) {
      return availableDates[selectedDateIndex.value];
    }
    return null;
  }

  TimeSlot? get selectedTime {
    if (selectedDate != null && 
        selectedTimeIndex.value >= 0 && 
        selectedTimeIndex.value < (selectedDate!.times?.length ?? 0)) {
      return selectedDate!.times![selectedTimeIndex.value];
    }
    return null;
  }

  bool get canAddToCart => 
    !isAddingToCart && 
    (product.isService != true || (selectedDate != null && selectedTime != null));

  String get selectedDateTimeText {
    if (selectedDate != null && selectedTime != null) {
      return '${selectedDate!.dateTitle}, ${selectedTime!.timeFrom} - ${selectedTime!.timeTo}';
    }
    return 'select_date_and_time'.tr;
  }

  /// Get cart item count for this specific product
  int get productCartQuantity {
    try {
      final cartController = Get.find<CartController>();
      final cartItems = cartController.cartItems.value.data?.items ?? [];
      
      final existingItem = cartItems.firstWhereOrNull(
        (item) => item.id == product.id,
      );
      
      return (existingItem?.qty ?? 0).toInt();
    } catch (e) {
      return 0;
    }
  }

  /// Check if product is already in cart
  bool get isInCart => productCartQuantity > 0;

  /// Debug method to check formatted values
  void debugCartData() {
    if (selectedDate != null && selectedTime != null) {
      print("=== Cart Data Debug ===");
      print("Original Date: ${selectedDate!.date}");
      print("Formatted Date: ${_formatDateForCart(selectedDate!.date)}");
      print("Original Time Key: ${selectedTime!.key}");
      print("Formatted Time Key: ${_formatTimeKeyForCart(selectedTime!.key)}");
      print("======================");
    }
  }
}
