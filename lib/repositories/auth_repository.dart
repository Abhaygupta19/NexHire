import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService = AuthService();

  Future<UserModel> login({required String email, required String password}) async {
    return await _authService.login(email: email, password: password);
  }

  Future<UserModel> register({required String fullName, required String email, required String password}) async {
    return await _authService.register(fullName: fullName, email: email, password: password);
  }

  Future<UserModel> getProfile() async {
    return await _authService.getProfile();
  }

  Future<UserModel> updateProfile({required Map<String, dynamic> data}) async {
    return await _authService.updateProfile(data: data);
  }

  Future<void> forgotPassword({required String email}) async {
    await _authService.forgotPassword(email);
  }

  Future<void> verifyOtp({required String email, required String otp}) async {
    await _authService.verifyOtp(email: email, otp: otp);
  }

  Future<void> resetPassword({required String email, required String newPassword}) async {
    await _authService.resetPassword(email: email, newPassword: newPassword);
  }

  Future<void> logout() async {
    await _authService.logout();
  }

  Future<bool> isLoggedIn() async {
    return await _authService.isLoggedIn();
  }
}
