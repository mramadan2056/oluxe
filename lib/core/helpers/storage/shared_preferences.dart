import 'dart:convert';

import 'package:oluxe/core/constants/app_constants.dart';
import 'package:oluxe/core/networking/models/address.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  SharedPreferences? _sharedPreferences;

  SharedPreferencesHelper._privateConstructor();

  static final SharedPreferencesHelper _instance =
      SharedPreferencesHelper._privateConstructor();

  factory SharedPreferencesHelper() {
    return _instance;
  }

  Future<void> _initSharedPreferences() async {
    if (_sharedPreferences == null) {
      _sharedPreferences = await SharedPreferences.getInstance();
    }
  }

  Future<void> setGuestAddress(GuestAddressModel address) async {
    await _ensureInitialized();
    final json = jsonEncode(address.toJson());
    await _sharedPreferences!.setString(AppConstants.guestAddress, json);
  }

  /// Get guest address from storage
  GuestAddressModel? getGuestAddress() {
    final json = getString(AppConstants.guestAddress);
    if (json != null) {
      try {
        final data = jsonDecode(json);
        return GuestAddressModel.fromJson(data);
      } catch (e) {
        print('Error parsing guest address: $e');
        return null;
      }
    }
    return null;
  }

  /// Clear guest address from storage
  Future<void> clearGuestAddress() async {
    await _ensureInitialized();
    await _sharedPreferences!.remove(AppConstants.guestAddress);
  }

  Future<void> init() async {
    await _initSharedPreferences();
  }

  Future<void> _ensureInitialized() async {
    if (_sharedPreferences == null) {
      await _initSharedPreferences();
    }
  }

  void saveString(String key, String value) {
    if (_sharedPreferences != null) {
      _sharedPreferences!.setString(key, value);
    } else {
      print('Warning: SharedPreferences not initialized. Call init() first.');
    }
  }

  void saveInt(String key, int value) {
    if (_sharedPreferences != null) {
      _sharedPreferences!.setInt(key, value);
    } else {
      print('Warning: SharedPreferences not initialized. Call init() first.');
    }
  }

  int? getInt(String key) {
    return _sharedPreferences?.getInt(key);
  }

  String? getString(String key) {
    return _sharedPreferences?.getString(key);
  }

  void saveBoolean(String key, bool value) {
    if (_sharedPreferences != null) {
      _sharedPreferences!.setBool(key, value);
    } else {
      print('Warning: SharedPreferences not initialized. Call init() first.');
    }
  }

  bool? getBoolean(String key) {
    return _sharedPreferences?.getBool(key);
  }

  Future<bool> clearCache() async {
    await _ensureInitialized();
    return _sharedPreferences!.clear();
  }

  Future<bool> remove(String key) async {
    await _ensureInitialized();
    return _sharedPreferences!.remove(key);
  }

  /// Set locale language
  Future<void> setLocale(String languageCode) async {
    await _ensureInitialized();
    await _sharedPreferences!.setString(AppConstants.localeLanguage, languageCode);
  }

  /// Get locale language
  String? getLocale() {
    return _sharedPreferences?.getString(AppConstants.localeLanguage);
  }

  /// Clear locale language
  Future<void> clearLocale() async {
    await _ensureInitialized();
    await _sharedPreferences!.remove(AppConstants.localeLanguage);
  }
}
