import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/features/more/language_state.dart';
import 'package:oluxe/features/home/navigation_controller.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
// import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/repositories/services_repository.dart';
import 'package:oluxe/core/networking/models/app_settings.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/features/more/pages/privacy_policy.dart';
import 'package:oluxe/features/more/pages/terms_page.dart';
import 'more_state.dart';

class MoreLogic extends GetxController with GetTickerProviderStateMixin {
  final MoreState state = MoreState();
  final LanguageState _languageState = Get.find<LanguageState>();

  @override
  void onInit() {
    super.onInit();
    _initAnimations();
    _loadSettings();
  }

  void _initAnimations() {
    state.fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    state.slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    state.fadeAnimation = CurvedAnimation(
      parent: state.fadeController,
      curve: Curves.easeOut,
    );

    state.slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: state.slideController,
      curve: Curves.elasticOut,
    ));

    // Start animations
    state.fadeController.forward();
    state.slideController.forward();
  }

  final ServicesRepository _servicesRepository = Get.put(ServicesRepository(), permanent: true);
  AppSettings? appSettings;

  Future<void> _loadSettings() async {
    final LoadingState<AppSettings> result = await _servicesRepository.getAppSettings();
    if (result.success) {
      appSettings = result.data;
      update();
    }
  }

  String getCurrentLanguageName() {
    final selectedLang = _languageState.selectedLanguage.value;
    if (selectedLang != null) {
      return Get.locale?.languageCode == 'ar' 
          ? selectedLang.nameArabic 
          : selectedLang.nameEnglish;
    }
    return Get.locale?.languageCode == 'ar' ? 'العربية' : 'English';
  }

  void changeLanguage(String languageCode) {
    final language = _languageState.languages.firstWhereOrNull(
      (lang) => lang.code == languageCode,
    );
    
    if (language != null) {
      _languageState.selectLanguage(language);
      
      // Update GetX locale
      final locale = Locale(languageCode);
      Get.updateLocale(locale);
      
      // Save language to SharedPreferences
      _saveLanguageToStorage(languageCode);
      
      // Refresh navigation controller titles
      _refreshNavigationTitles();
      
      // Show success message
      Get.snackbar(
        'تم تغيير اللغة',
        'تم تغيير اللغة بنجاح. سيتم إعادة تشغيل التطبيق لتطبيق التغييرات.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      
      // Restart app after delay
      Future.delayed(const Duration(seconds: 2), () {
        _restartApp();
      });
    }
    
    Get.back(); // Close bottom sheet
    update(); // Update UI
  }

  Future<void> _saveLanguageToStorage(String languageCode) async {
    try {
      final sharedPrefs = SharedPreferencesHelper();
      await sharedPrefs.init();
      await sharedPrefs.setLocale(languageCode);
      print('Language saved to storage: $languageCode');
    } catch (e) {
      print('Error saving language to storage: $e');
    }
  }

  // Removed unused _getCurrentLanguageFromStorage

  void _refreshNavigationTitles() {
    try {
      // Find and update navigation controller
      final navigationController = Get.find<NavigationController>();
      {
        // Update locale and refresh titles
        final newLocale = Locale(Get.locale?.languageCode ?? 'ar', Get.locale?.countryCode ?? 'SA');
        navigationController.updateLocale(newLocale);
      }
    } catch (e) {
      print('Error refreshing navigation titles: $e');
    }
  }

  void _restartApp() {
    try {
      // Navigate to main navigation screen to restart app
      Get.back();
      Get.offAllNamed(Routes.mainNavigationScreen);
    } catch (e) {
      print('Error restarting app: $e');
            Get.back();

      // Fallback: just go back to main
      Get.offAllNamed(Routes.mainNavigationScreen);
    }
  }

  void navigateToAboutApp() {
    Get.toNamed(Routes.ABOUT_APP);
  }

  void navigateToFAQ() {
    Get.toNamed(Routes.FAQ);
  }

  void navigateToContactUs() {
    Get.toNamed(Routes.CONTACT_US);
  }

  void navigateToPrivacy() {
    final String fallbackAr = 'سياسة الخصوصية الافتراضية: نقوم بحماية بياناتك ولن نشاركها دون إذنك.';
    final String fallbackEn = 'Default Privacy Policy: We protect your data and will not share it without your consent.';
    final String languageCode = Get.locale?.languageCode ?? 'ar';
    final String content = ((appSettings?.other.privacyPolicy ?? '').isNotEmpty)
        ? appSettings!.other.privacyPolicy!
        : (languageCode == 'ar' ? fallbackAr : fallbackEn);
    Get.to(() => PrivacyPolicyPage(content: content));
  }

  void navigateToTerms() {
    final String fallbackAr = 'الشروط والأحكام الافتراضية: باستخدامك للتطبيق فإنك توافق على الالتزام بالقواعد.';
    final String fallbackEn = 'Default Terms & Conditions: By using the app, you agree to abide by the rules.';
    final String languageCode = Get.locale?.languageCode ?? 'ar';
    final String content = ((appSettings?.other.terms ?? '').isNotEmpty)
        ? appSettings!.other.terms!
        : (languageCode == 'ar' ? fallbackAr : fallbackEn);
    Get.to(() => TermsPage(content: content));
  }

  @override
  void onClose() {
    state.fadeController.dispose();
    state.slideController.dispose();
    super.onClose();
  }
}
