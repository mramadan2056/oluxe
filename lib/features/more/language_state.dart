 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/networking/models/language_model.dart';

class LanguageState {
  LanguageState() {
    initializeLanguages();
  }

  // Available languages
  final RxList<LanguageModel> languages = <LanguageModel>[].obs;
  final Rx<LanguageModel?> selectedLanguage = Rx<LanguageModel?>(null);
  
  // Loading states
  final RxBool isLoading = false.obs;
  final RxBool isUpdating = false.obs;
  
  // Error handling
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  
  // UI states
  final RxBool hasChanges = false.obs;
  
  /// Initialize available languages
  void initializeLanguages() {
    languages.value = [
      LanguageModel(
        code: 'ar',
        nameEnglish: 'Arabic',
        nameArabic: 'العربية',
        flag: '🇸🇦',
      ),
      LanguageModel(
        code: 'en',
        nameEnglish: 'English',
        nameArabic: 'الإنجليزية',
        flag: '🇺🇸',
      ),
    ];
    
    // Set current language as selected
    final currentLocale = Get.locale?.languageCode ?? 'ar';
    selectedLanguage.value = languages.firstWhereOrNull(
      (lang) => lang.code == currentLocale
    );
  }
 
  /// Select a language
  void selectLanguage(LanguageModel language) {
    final previousLanguage = selectedLanguage.value;
    selectedLanguage.value = language;
 SharedPreferencesHelper().saveString(selectedLanguage.value!.code  ,AppConstants.local);
    hasChanges.value = previousLanguage?.code != language.code;
  }
  
  /// Clear error state
  void clearError() {
    hasError.value = false;
    errorMessage.value = '';
  }
  
  /// Reset changes
  void resetChanges() {
    final currentLocale = Get.locale?.languageCode ?? 'ar';
    selectedLanguage.value = languages.firstWhereOrNull(
      (lang) => lang.code == currentLocale
    );
    hasChanges.value = false;
  }
}
