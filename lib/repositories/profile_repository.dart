import '../config/constants/api_constants.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class ProfileRepository {
  final ApiService _apiService = ApiService();

  // ==========================
  // GET PROFILE
  // ==========================

  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.get(
        ApiConstants.profile,
      );

      return UserModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to fetch profile: $e',
      );
    }
  }

  // ==========================
  // UPDATE PROFILE
  // ==========================

  Future<UserModel> updateProfile({
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _apiService.put(
        ApiConstants.updateProfile,
        data: data,
      );

      return UserModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to update profile: $e',
      );
    }
  }

  // ==========================
  // UPDATE PROFILE IMAGE
  // ==========================

  Future<UserModel> updateProfileImage({
    required String imageUrl,
  }) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.profile}/image',
        data: {
          'imageUrl': imageUrl,
        },
      );

      return UserModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to update profile image: $e',
      );
    }
  }

  // ==========================
  // UPDATE SKILLS
  // ==========================

  Future<UserModel> updateSkills({
    required List<String> skills,
  }) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.profile}/skills',
        data: {
          'skills': skills,
        },
      );

      return UserModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to update skills: $e',
      );
    }
  }

  // ==========================
  // UPDATE EDUCATION
  // ==========================

  Future<UserModel> updateEducation({
    required List<String> education,
  }) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.profile}/education',
        data: {
          'education': education,
        },
      );

      return UserModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to update education: $e',
      );
    }
  }

  // ==========================
  // UPDATE EXPERIENCE
  // ==========================

  Future<UserModel> updateExperience({
    required List<String> experience,
  }) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.profile}/experience',
        data: {
          'experience': experience,
        },
      );

      return UserModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to update experience: $e',
      );
    }
  }

  // ==========================
  // DELETE ACCOUNT
  // ==========================

  Future<bool> deleteAccount() async {
    try {
      await _apiService.delete(
        ApiConstants.profile,
      );

      return true;
    } catch (e) {
      throw Exception(
        'Failed to delete account: $e',
      );
    }
  }

  // ==========================
  // CHANGE PASSWORD
  // ==========================

  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await _apiService.post(
        '${ApiConstants.profile}/change-password',
        data: {
          'oldPassword': oldPassword,
          'newPassword': newPassword,
        },
      );

      return true;
    } catch (e) {
      throw Exception(
        'Failed to change password: $e',
      );
    }
  }

  // ==========================
  // UPDATE NOTIFICATION SETTINGS
  // ==========================

  Future<bool> updateNotificationSettings({
    required bool emailNotifications,
    required bool pushNotifications,
  }) async {
    try {
      await _apiService.put(
        '${ApiConstants.profile}/settings',
        data: {
          'emailNotifications':
          emailNotifications,
          'pushNotifications':
          pushNotifications,
        },
      );

      return true;
    } catch (e) {
      throw Exception(
        'Failed to update settings: $e',
      );
    }
  }
}