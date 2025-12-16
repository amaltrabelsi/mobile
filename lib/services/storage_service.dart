import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/auth/user.dart';
import '../utils/constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();
  
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  SharedPreferences? _prefs;
  
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  // Token Management (Secure)
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConstants.tokenKey, value: token);
  }
  
  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.tokenKey);
  }
  
  Future<void> deleteToken() async {
    await _secureStorage.delete(key: AppConstants.tokenKey);
  }
  
  // User Data (Secure)
  Future<void> saveUser(User user) async {
    final userJson = jsonEncode(user.toJson());
    await _secureStorage.write(key: AppConstants.userKey, value: userJson);
  }
  
  Future<User?> getUser() async {
    final userJson = await _secureStorage.read(key: AppConstants.userKey);
    if (userJson == null) return null;
    
    try {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }
  
  Future<void> deleteUser() async {
    await _secureStorage.delete(key: AppConstants.userKey);
  }
  
  // Recent Searches (Shared Preferences)
  Future<void> saveRecentSearch(Map<String, dynamic> search) async {
    if (_prefs == null) await init();
    
    final recentSearches = getRecentSearches();
    recentSearches.insert(0, search);
    
    // Keep only last 10 searches
    if (recentSearches.length > 10) {
      recentSearches.removeRange(10, recentSearches.length);
    }
    
    final searchesJson = jsonEncode(recentSearches);
    await _prefs!.setString(AppConstants.recentSearchesKey, searchesJson);
  }
  
  List<Map<String, dynamic>> getRecentSearches() {
    if (_prefs == null) return [];
    
    final searchesJson = _prefs!.getString(AppConstants.recentSearchesKey);
    if (searchesJson == null) return [];
    
    try {
      final searchesList = jsonDecode(searchesJson) as List<dynamic>;
      return searchesList.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }
  
  Future<void> clearRecentSearches() async {
    if (_prefs == null) await init();
    await _prefs!.remove(AppConstants.recentSearchesKey);
  }
  
  // Clear all data
  Future<void> clearAll() async {
    await deleteToken();
    await deleteUser();
    await clearRecentSearches();
  }
}

