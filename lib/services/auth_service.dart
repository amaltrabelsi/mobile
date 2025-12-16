import 'package:dio/dio.dart';
import '../config/api_config.dart';
import '../models/auth/login_request.dart';
import '../models/auth/login_response.dart';
import '../models/auth/user.dart';
import 'api_service.dart';
import 'storage_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  
  /// Login user and save token
  Future<LoginResponse> login(String username, String password, String accountCode) async {
    try {
      final request = LoginRequest(
        username: username,
        password: password,
        accountCode: accountCode,
      );
      
      final response = await _apiService.post(
        ApiConfig.auth,
        data: request.toJson(),
      );
      
      final loginResponse = LoginResponse.fromJson(response.data);
      
      if (loginResponse.isSuccess) {
        // Save token
        await _storageService.saveToken(loginResponse.token!);
        
        // Save user data
        final user = User.fromLoginResponse(response.data);
        await _storageService.saveUser(user);
      }
      
      return loginResponse;
    } on DioException catch (e) {
      if (e.response != null) {
        return LoginResponse(
          message: e.response?.data['message']?.toString() ?? 'Login failed',
        );
      }
      return LoginResponse(message: 'Network error: ${e.message}');
    } catch (e) {
      return LoginResponse(message: 'Unexpected error: $e');
    }
  }
  
  /// Logout user and clear data
  Future<void> logout() async {
    await _storageService.clearAll();
  }
  
  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await _storageService.getToken();
    return token != null && token.isNotEmpty;
  }
  
  /// Get current user
  Future<User?> getCurrentUser() async {
    return await _storageService.getUser();
  }
}

