import '../config/constants/api_constants.dart';
import '../models/user_model.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  Future<UserModel> login({required String email, required String password}) async {
    try {
      final response = await _apiService.post(ApiConstants.login, data: {'email': email, 'password': password});
      final data = response.data;
      if (data == null) throw Exception('Empty response');
      
      final token = data['token'] ?? data['data']?['token'];
      if (token != null) await _apiService.saveAccessToken(token);

      final userJson = data['user'] ?? data['data']?['user'] ?? data['data'];
      return UserModel.fromJson(userJson as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<UserModel> register({required String fullName, required String email, required String password}) async {
    try {
      final response = await _apiService.post(ApiConstants.register, data: {'fullName': fullName, 'email': email, 'password': password});
      final data = response.data;
      if (data == null) throw Exception('Empty response');

      final token = data['token'] ?? data['data']?['token'];
      if (token != null) await _apiService.saveAccessToken(token);

      final userJson = data['user'] ?? data['data']?['user'] ?? data['data'];
      return UserModel.fromJson(userJson as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.get(ApiConstants.profile);
      final data = response.data;
      if (data == null) throw Exception('Empty response');
      final userJson = data['data'] ?? data;
      return UserModel.fromJson(userJson as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to load profile: $e');
    }
  }

  Future<UserModel> updateProfile({required Map<String, dynamic> data}) async {
    try {
      final response = await _apiService.put(ApiConstants.updateProfile, data: data);
      final resData = response.data;
      if (resData == null) throw Exception('Empty response');
      final userJson = resData['data'] ?? resData;
      return UserModel.fromJson(userJson as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Profile update failed: $e');
    }
  }

  Future<void> forgotPassword(String email) async {
    await _apiService.post(ApiConstants.forgotPassword, data: {'email': email});
  }

  Future<void> verifyOtp({required String email, required String otp}) async {
    await _apiService.post(ApiConstants.verifyOtp, data: {'email': email, 'otp': otp});
  }

  Future<void> resetPassword({required String email, required String newPassword}) async {
    await _apiService.post(ApiConstants.resetPassword, data: {'email': email, 'newPassword': newPassword});
  }

  Future<void> logout() async {
    try {
      await _apiService.post(ApiConstants.logout);
    } catch (_) {}
    await _apiService.clearToken();
  }

  Future<bool> isLoggedIn() async {
    final token = await _apiService.getAccessToken();
    return token != null && token.isNotEmpty;
  }

  Future<String?> getToken() async => await _apiService.getAccessToken();
}
