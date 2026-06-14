import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get _getPrefs {
    if (_prefs == null) {
      throw Exception('StorageService not initialized');
    }
    return _prefs!;
  }

  Future<bool> setString(String key, String value) async => _getPrefs.setString(key, value);
  String? getString(String key) => _getPrefs.getString(key);
  Future<bool> setBool(String key, bool value) async => _getPrefs.setBool(key, value);
  bool getBool(String key, {bool defaultValue = false}) => _getPrefs.getBool(key) ?? defaultValue;
  
  Future<bool> saveJson(String key, Map<String, dynamic> json) async => _getPrefs.setString(key, jsonEncode(json));
  Map<String, dynamic>? getJson(String key) {
    final data = _getPrefs.getString(key);
    return data != null ? jsonDecode(data) : null;
  }

  Future<bool> remove(String key) async => _getPrefs.remove(key);
  Future<bool> clearAll() async => _getPrefs.clear();

  static const String onboardingKey = 'onboarding_completed';
  Future<void> setOnboardingCompleted() async => setBool(onboardingKey, true);
  bool isOnboardingCompleted() => getBool(onboardingKey);
}
