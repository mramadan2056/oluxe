import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/networking/models/country_model.dart';
import 'package:oluxe/core/repositories/address_repository.dart';
import 'package:oluxe/core/networking/loading_state.dart';

class GuestUserController extends GetxController {
  final SharedPreferencesHelper _storage = Get.find<SharedPreferencesHelper>();
  final AddressRepository _addressRepository = Get.find<AddressRepository>();
  
  // Guest States
  var isGuest = true.obs;
  var guestToken = ''.obs;
  var isInitialized = false.obs;

  // Countries Management
  final RxList<CountryModel> countries = <CountryModel>[].obs;
  final RxBool isCountriesLoading = false.obs;
  final RxString countriesError = ''.obs;
  final Rx<CountryModel?> selectedCountry = Rx<CountryModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _initializeGuestToken();
    _initializeDefaultCountry();
  }

  @override
  void onReady() {
    super.onReady();
    isInitialized.value = true;
    loadCountries(); // Load countries after initialization
  }

  /// Initialize guest token (device-based)
  Future<void> _initializeGuestToken() async {
    try {
      String? storedToken = _storage.getString(AppConstants.guestToken);
      
      if (storedToken != null && storedToken.isNotEmpty) {
        guestToken.value = storedToken;
        print('✅ Found existing guest token: ${storedToken.substring(0, 10)}...');
      } else {
        String newToken = await _generateDeviceToken();
        guestToken.value = newToken;
          _storage.saveString(AppConstants.guestToken, newToken);
        print('✅ Generated new guest token: ${newToken.substring(0, 10)}...');
      }
    } catch (e) {
      print('❌ Error initializing guest token: $e');
      // Fallback token
      String fallbackToken = 'guest_${DateTime.now().millisecondsSinceEpoch}';
      guestToken.value = fallbackToken;
        _storage.saveString(AppConstants.guestToken, fallbackToken);
    }
  }

  /// Generate device-based unique token
  Future<String> _generateDeviceToken() async {
    String deviceId = "simulator";
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo deviceData = await deviceInfoPlugin.androidInfo;
        deviceId = "${deviceData.id}_${deviceData.brand}_${deviceData.model}";
      } else if (Platform.isIOS) {
        IosDeviceInfo deviceData = await deviceInfoPlugin.iosInfo;
        deviceId = "${deviceData.model}_${deviceData.identifierForVendor}";
      }
    } on PlatformException catch (e) {
      print('❌ Platform exception: $e');
      deviceId = "${Platform.operatingSystem}_simulator_${DateTime.now().millisecondsSinceEpoch}";
    }
    
    return "guest_$deviceId";
  }

  /// Initialize default country (Kuwait)
  void _initializeDefaultCountry() {
    selectedCountry.value = CountryModel(
      id: 1,
      name: 'Kuwait',
      key: '965',
      flag: '🇰🇼',
    );
  }

  /// Load countries from API with enhanced error handling
  Future<void> loadCountries() async {
    if (isCountriesLoading.value) return; // Prevent multiple calls
    
    isCountriesLoading.value = true;
    countriesError.value = '';
    
    try {
      final result = await _addressRepository.getSupportedCountries();
      
      if (result.success && result.data != null && result.data!.isNotEmpty) {
        countries.assignAll(result.data!);
        print('✅ Loaded countries: ${countries.length}');
        
        // Set default country (Kuwait) if available
        final defaultCountry = countries.firstWhereOrNull((c) => c.key == '965') ?? 
                              countries.firstOrNull;
        
        if (defaultCountry != null) {
          selectedCountry.value = defaultCountry;
          print('✅ Set default country: ${defaultCountry.name}');
        }
      } else {
        // Fallback to mock data if API fails
        await _loadMockCountries();
        countriesError.value = result.message ?? 'failed_to_load_countries'.tr;
        print('⚠️ API failed, using mock data: ${result.message}');
      }
    } catch (e) {
      print('❌ Error loading countries: $e');
      await _loadMockCountries();
      countriesError.value = e.toString();
    } finally {
      isCountriesLoading.value = false;
    }
  }

  /// Load mock countries as fallback
  Future<void> _loadMockCountries() async {
    final mockCountries = [
      CountryModel(id: 1, name: 'Kuwait', key: '965', flag: '🇰🇼'),
      CountryModel(id: 2, name: 'Saudi Arabia', key: '966', flag: '🇸🇦'),
      CountryModel(id: 3, name: 'UAE', key: '971', flag: '🇦🇪'),
      CountryModel(id: 4, name: 'Qatar', key: '974', flag: '🇶🇦'),
      CountryModel(id: 5, name: 'Bahrain', key: '973', flag: '🇧🇭'),
      CountryModel(id: 6, name: 'Oman', key: '968', flag: '🇴🇲'),
      CountryModel(id: 7, name: 'Jordan', key: '962', flag: '🇯🇴'),
      CountryModel(id: 8, name: 'Lebanon', key: '961', flag: '🇱🇧'),
      CountryModel(id: 9, name: 'Egypt', key: '20', flag: '🇪🇬'),
      CountryModel(id: 10, name: 'Iraq', key: '964', flag: '🇮🇶'),
    ];
    
    countries.assignAll(mockCountries);
    
    // Set Kuwait as default
    final kuwait = mockCountries.firstWhereOrNull((c) => c.key == '965');
    if (kuwait != null) {
      selectedCountry.value = kuwait;
    }
    
    print('✅ Loaded mock countries: ${mockCountries.length}');
  }

  /// Set selected country with validation
  void setSelectedCountry(CountryModel country) {
    if (country.key?.isNotEmpty == true) {
      selectedCountry.value = country;
      print('🌍 Selected country: ${country.name} (+${country.key})');
    } else {
      print('❌ Invalid country data: ${country.name}');
    }
  }

  /// Retry loading countries
  Future<void> retryLoadingCountries() async {
    countriesError.value = '';
    await loadCountries();
  }

  /// Get current guest token
  String get currentGuestToken => guestToken.value;

  /// Reset guest session (clear cart, etc.)
  Future<void> resetGuestSession() async {
    try {
      String newToken = await _generateDeviceToken();
      guestToken.value = newToken;
        _storage.saveString(AppConstants.guestToken, newToken);
      
      _showSuccessMessage('session_reset'.tr);
      print('✅ Guest session reset with new token');
    } catch (e) {
      print('❌ Error resetting session: $e');
      _showErrorMessage('error_resetting_session'.tr);
    }
  }

  /// Clear all guest data
  Future<void> clearGuestData() async {
    try {
      await _storage.remove(AppConstants.guestToken);
      guestToken.value = '';
      
      // Reinitialize
      await _initializeGuestToken();
      print('✅ Guest data cleared and reinitialized');
    } catch (e) {
      print('❌ Error clearing guest data: $e');
    }
  }

  /// Check if guest session is valid
  bool get isValidGuestSession => 
      guestToken.value.isNotEmpty && isInitialized.value;

  /// Get country by phone code
  CountryModel? getCountryByCode(String phoneCode) {
    return countries.firstWhereOrNull((c) => c.key == phoneCode);
  }

  /// Get formatted phone number
  String getFormattedPhone(String phoneNumber) {
    if (selectedCountry.value?.key != null) {
      return '+${selectedCountry.value!.key}$phoneNumber';
    }
    return phoneNumber;
  }

  /// Show success message
  void _showSuccessMessage(String message) {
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

  /// Show error message
  void _showErrorMessage(String message) {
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

  /// Debug method
  void debugPrintState() {
    print('=== Guest User Controller State ===');
    print('Guest Token: ${guestToken.value.substring(0, 10)}...');
    print('Is Initialized: ${isInitialized.value}');
    print('Countries Loaded: ${countries.length}');
    print('Selected Country: ${selectedCountry.value?.name}');
    print('Is Valid Session: $isValidGuestSession');
    print('=====================================');
  }
}
