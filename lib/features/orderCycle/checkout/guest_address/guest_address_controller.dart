import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/networking/models/address.dart';
import 'package:oluxe/core/networking/models/address_models.dart';
import 'package:oluxe/core/networking/models/country_model.dart';
import 'package:oluxe/core/repositories/address_repository.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/routes/app_pages.dart';

class GuestAddressController extends GetxController {
  final SharedPreferencesHelper _storage = Get.find<SharedPreferencesHelper>();
  final AddressRepository _addressRepository = Get.find<AddressRepository>();
  final GuestUserController _guestController = Get.find<GuestUserController>();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController blockCtrl = TextEditingController();
  final TextEditingController streetCtrl = TextEditingController();
  final TextEditingController buildingCtrl = TextEditingController();
  final TextEditingController avenueCtrl = TextEditingController();
  final TextEditingController floorCtrl = TextEditingController();
  final TextEditingController flatCtrl = TextEditingController();
  final TextEditingController additionsCtrl = TextEditingController();

  // Form validation and saving
  final RxBool isFormValid = false.obs;
  final RxBool isSaving = false.obs;
  final RxBool hasStoredAddress = false.obs;

  // Storage management
  GuestAddressModel? _storedAddress;

  // Country selection (delegate to GuestUserController)
  CountryModel? get selectedCountry => _guestController.selectedCountry.value;
  String get countryCode => selectedCountry != null 
      ? '+${selectedCountry!.key}' 
      : '+965';

  @override
  void onInit() {
    super.onInit();
    _checkStoredAddress();
    _setupFormValidation();
  }

  @override
  void onClose() {
    _disposeControllers();
    super.onClose();
  }

  /// Check if there's a stored address and initialize form
  Future<void> _checkStoredAddress() async {
    try {
      _storedAddress = _storage.getGuestAddress();
      
      if (_storedAddress != null) {
        hasStoredAddress.value = true;
        _initializeFromStoredAddress(_storedAddress!);
        print('✅ Found stored guest address for: ${_storedAddress!.name}');
      } else {
        hasStoredAddress.value = false;
        _initializeDefaultValues();
        print('📝 No stored address found, using defaults');
      }
    } catch (e) {
      print('❌ Error loading stored address: $e');
      hasStoredAddress.value = false;
      _initializeDefaultValues();
    }
  }

  /// Initialize form from stored guest address
  void _initializeFromStoredAddress(GuestAddressModel address) {
    nameCtrl.text = address.name ?? '';
    emailCtrl.text = address.email ?? '';
    
    // Extract phone number without country code
    String phone = address.phone ?? '';
    if (phone.startsWith('+')) {
      // Try to extract country code and phone number
      for (final country in _guestController.countries) {
        String countryCodeWithPlus = '+${country.key}';
        if (phone.startsWith(countryCodeWithPlus)) {
          _guestController.setSelectedCountry(country);
          phoneCtrl.text = phone.substring(countryCodeWithPlus.length);
          break;
        }
      }
    } else {
      phoneCtrl.text = phone;
    }
    
    blockCtrl.text = address.block ?? '';
    streetCtrl.text = address.street ?? '';
    buildingCtrl.text = address.building ?? '';
    avenueCtrl.text = address.avenue ?? '';
    floorCtrl.text = address.floor ?? '';
    flatCtrl.text = address.flat ?? '';
    additionsCtrl.text = address.additions ?? '';
    
    print('📋 Initialized form with stored address data');
  }

  /// Initialize with default values for new address
  void _initializeDefaultValues() {
    nameCtrl.clear();
    emailCtrl.clear();
    phoneCtrl.clear();
    blockCtrl.clear();
    streetCtrl.clear();
    buildingCtrl.clear();
    avenueCtrl.clear();
    floorCtrl.clear();
    flatCtrl.clear();
    additionsCtrl.clear();
  }

  /// Setup form validation listeners
  void _setupFormValidation() {
    nameCtrl.addListener(_validateForm);
    emailCtrl.addListener(_validateForm);
    phoneCtrl.addListener(_validateForm);
    blockCtrl.addListener(_validateForm);
    streetCtrl.addListener(_validateForm);
    buildingCtrl.addListener(_validateForm);
    avenueCtrl.addListener(_validateForm);
    floorCtrl.addListener(_validateForm);
    flatCtrl.addListener(_validateForm);
    additionsCtrl.addListener(_validateForm);
  }

  /// Set selected country (delegate to GuestUserController)
  void setCountry(CountryModel country) {
    _guestController.setSelectedCountry(country);
    _validateForm(); // Re-validate when country changes
  }

  /// Validate form
  void _validateForm() {
    final isValid = nameCtrl.text.trim().isNotEmpty &&
                   nameCtrl.text.trim().length >= 2 &&
                   phoneCtrl.text.trim().isNotEmpty &&
                   phoneCtrl.text.trim().length >= 8 &&
                   emailCtrl.text.trim().isNotEmpty &&
                   GetUtils.isEmail(emailCtrl.text.trim()) &&
                   blockCtrl.text.trim().isNotEmpty &&
                   streetCtrl.text.trim().isNotEmpty &&
                   buildingCtrl.text.trim().isNotEmpty;

    isFormValid.value = isValid;
  }

  /// Validation methods
  String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'name_required'.tr;
    }
    if (value.trim().length < 2) {
      return 'name_too_short'.tr;
    }
    return null;
  }

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'email_required'.tr;
    }
    if (!GetUtils.isEmail(value.trim())) {
      return 'email_invalid'.tr;
    }
    return null;
  }

  String? phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'phone_required'.tr;
    }
    if (value.trim().length < 8) {
      return 'phone_too_short'.tr;
    }
    return null;
  }

  String? requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'this_field_required'.tr;
    }
    return null;
  }

  /// Validate all fields with user feedback
  bool validateAll() {
    if (nameCtrl.text.trim().isEmpty) {
      _showErrorSnackbar('name_required'.tr);
      return false;
    }
    
    if (nameCtrl.text.trim().length < 2) {
      _showErrorSnackbar('name_too_short'.tr);
      return false;
    }
    
    if (phoneCtrl.text.trim().isEmpty) {
      _showErrorSnackbar('phone_required'.tr);
      return false;
    }
    
    if (phoneCtrl.text.trim().length < 8) {
      _showErrorSnackbar('phone_too_short'.tr);
      return false;
    }
    
    if (emailCtrl.text.trim().isEmpty) {
      _showErrorSnackbar('email_required'.tr);
      return false;
    }
    
    if (!GetUtils.isEmail(emailCtrl.text.trim())) {
      _showErrorSnackbar('email_invalid'.tr);
      return false;
    }
    
    if (blockCtrl.text.trim().isEmpty) {
      _showErrorSnackbar('block_required'.tr);
      return false;
    }
    
    if (streetCtrl.text.trim().isEmpty) {
      _showErrorSnackbar('street_required'.tr);
      return false;
    }
    
    if (buildingCtrl.text.trim().isEmpty) {
      _showErrorSnackbar('building_required'.tr);
      return false;
    }
    
    return true;
  }

  /// Build guest address model
  GuestAddressModel buildGuestAddress() {
    return GuestAddressModel(
      name: nameCtrl.text.trim(),
      email: emailCtrl.text.trim(),
      phone: countryCode + phoneCtrl.text.trim(),
      block: blockCtrl.text.trim(),
      street: streetCtrl.text.trim(),
      building: buildingCtrl.text.trim(),
      avenue: avenueCtrl.text.trim().isNotEmpty ? avenueCtrl.text.trim() : null,
      floor: floorCtrl.text.trim().isNotEmpty ? floorCtrl.text.trim() : null,
      flat: flatCtrl.text.trim().isNotEmpty ? flatCtrl.text.trim() : null,
      additions: additionsCtrl.text.trim().isNotEmpty ? additionsCtrl.text.trim() : null,
    );
  }

  /// Save guest address to storage and proceed to checkout
  Future<void> saveGuestAddress() async {
    if (!validateAll()) return;
    
    isSaving.value = true;
    
    try {
      final address = buildGuestAddress();
      
      // Save to storage
      await _storage.setGuestAddress(address);
      _storedAddress = address;
      hasStoredAddress.value = true;
      
      _showSuccessSnackbar(
        hasStoredAddress.value 
            ? 'address_updated_successfully'.tr 
            : 'address_saved_successfully'.tr
      );
      
      print('✅ Guest address saved successfully');
      print('📱 Phone: ${address.phone}');
      print('📧 Email: ${address.email}');
      
      // Navigate to order summary or checkout
      Get.toNamed(Routes.ORDER_SUMMARY,  );
      
    } catch (e) {
      print('❌ Error saving guest address: $e');
      _showErrorSnackbar('error_saving_address'.tr);
    } finally {
      isSaving.value = false;
    }
  }

  /// Show success snackbar
  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'success'.tr,
      message,
      backgroundColor: AppColors.goldColor,
      colorText: AppColors.whiteColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
      margin: EdgeInsets.all(16),
      borderRadius: 8,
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
      margin: EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  /// Dispose controllers
  void _disposeControllers() {
    // nameCtrl.dispose();
    // emailCtrl.dispose();
    // phoneCtrl.dispose();
    // blockCtrl.dispose();
    // streetCtrl.dispose();
    // buildingCtrl.dispose();
    // avenueCtrl.dispose();
    // floorCtrl.dispose();
    // flatCtrl.dispose();
    // additionsCtrl.dispose();
  }
}
