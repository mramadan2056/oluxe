import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/helpers/device_helper.dart';
import 'package:oluxe/core/routes/app_pages.dart';

class OnBoardingController extends GetxController {
  final SharedPreferencesHelper _storage = Get.find<SharedPreferencesHelper>();
  
  var selectedIndex = 0.obs;
  var isInitializing = true.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await _initializeGuestUser();
  }

  /// Initialize guest user system
  Future<void> _initializeGuestUser() async {
    try {
      isInitializing.value = true;
      
      // Initialize guest token if not exists
      await _ensureGuestToken();
      
      // Set guest mode
      _storage.saveBoolean(AppConstants.isGuestMode, true);
      
      print("Guest user initialized successfully");
    } catch (e) {
      print("Error initializing guest user: $e");
    } finally {
      isInitializing.value = false;
    }
  }

  /// Ensure guest token exists
  Future<void> _ensureGuestToken() async {
    String? existingToken = _storage.getString(AppConstants.guestToken);
    
    if (existingToken == null || existingToken.isEmpty) {
      String newToken = await DeviceHelper.getDeviceUniqueId();
      _storage.saveString(AppConstants.guestToken, newToken);
      print("New guest token created: $newToken");
    } else {
      print("Existing guest token found: $existingToken");
    }
  }

  // Navigation helpers
  bool isSelected(int index) => selectedIndex.value == index;

  bool get isFirstTime => 
      _storage.getBoolean(AppConstants.isFirstTime) ?? true;

  bool get isGuestMode => 
      _storage.getBoolean(AppConstants.isGuestMode) ?? true;

  String? get guestToken => 
      _storage.getString(AppConstants.guestToken);

  void finishOnboarding() {
    _storage.saveBoolean(AppConstants.isFirstTime, true);
    Get.offNamed(Routes.mainNavigationScreen);
  }

  void skipOnboarding() {
    finishOnboarding();
  }

  void init() => _checkFirstTime();

  void _checkFirstTime() async {
    // Wait for initialization to complete
    await Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 100));
      return isInitializing.value;
    });

    String route = isFirstTime 
        ? Routes.onboardingScreen 
        : Routes.mainNavigationScreen;
        
    Future.delayed(const Duration(seconds: 3), () {
          _storage.saveBoolean(AppConstants.isFirstTime, false);

      Get.offNamed(route);
    });
  }

  /// Reset guest data (for testing or cleanup)
  void resetGuestData() {
    _storage.remove(AppConstants.guestToken);
    _storage.remove(AppConstants.isFirstTime);
    _storage.remove(AppConstants.isGuestMode);
  }

  /// Get guest info for debugging
  Map<String, dynamic> getGuestInfo() {
    return {
      'isFirstTime': isFirstTime,
      'isGuestMode': isGuestMode,
      'guestToken': guestToken,
      'isInitializing': isInitializing.value,
    };
  }
}
