import '../config/constants/api_constants.dart';
import '../models/resume_model.dart';
import 'api_service.dart';

class ResumeService {
  final ApiService _apiService = ApiService();

  // ==========================
  // Upload Resume
  // ==========================

  Future<ResumeModel> uploadResume({
    required String filePath,
  }) async {
    try {
      final response =
      await _apiService.uploadFile(
        endpoint:
        ApiConstants.uploadResume,
        filePath: filePath,
      );

      return ResumeModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Resume upload failed: $e',
      );
    }
  }

  // ==========================
  // Get User Resumes
  // ==========================

  Future<List<ResumeModel>> getResumes() async {
    try {
      final response =
      await _apiService.get(
        ApiConstants.uploadResume,
      );

      final List<dynamic> data =
          response.data;

      return data
          .map(
            (json) =>
            ResumeModel.fromJson(json),
      )
          .toList();
    } catch (e) {
      throw Exception(
        'Failed to fetch resumes: $e',
      );
    }
  }

  // ==========================
  // Get Resume By Id
  // ==========================

  Future<ResumeModel> getResumeById(
      String resumeId,
      ) async {
    try {
      final response =
      await _apiService.get(
        '${ApiConstants.uploadResume}/$resumeId',
      );

      return ResumeModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to load resume: $e',
      );
    }
  }

  // ==========================
  // Delete Resume
  // ==========================

  Future<bool> deleteResume(
      String resumeId,
      ) async {
    try {
      await _apiService.delete(
        '${ApiConstants.uploadResume}/$resumeId',
      );

      return true;
    } catch (e) {
      throw Exception(
        'Resume deletion failed: $e',
      );
    }
  }

  // ==========================
  // Analyze Resume
  // ==========================

  Future<ResumeModel> analyzeResume(
      String resumeId,
      ) async {
    try {
      final response =
      await _apiService.post(
        ApiConstants.resumeAnalysis,
        data: {
          'resumeId': resumeId,
        },
      );

      return ResumeModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Resume analysis failed: $e',
      );
    }
  }

  // ==========================
  // Set Default Resume
  // ==========================

  Future<ResumeModel> setDefaultResume(
      String resumeId,
      ) async {
    try {
      final response =
      await _apiService.patch(
        '${ApiConstants.uploadResume}/default',
        data: {
          'resumeId': resumeId,
        },
      );

      return ResumeModel.fromJson(
        response.data,
      );
    } catch (e) {
      throw Exception(
        'Failed to set default resume: $e',
      );
    }
  }

  // ==========================
  // Resume Templates
  // ==========================

  Future<List<dynamic>>
  getResumeTemplates() async {
    try {
      final response =
      await _apiService.get(
        ApiConstants.resumeTemplates,
      );

      return response.data;
    } catch (e) {
      throw Exception(
        'Failed to load templates: $e',
      );
    }
  }

  // ==========================
  // Generate Resume
  // ==========================

  Future<Map<String, dynamic>>
  generateResume({
    required String fullName,
    required String email,
    required String phone,
    required String summary,
    required List<String> skills,
    required List<String> experience,
    required List<String> education,
  }) async {
    try {
      final response =
      await _apiService.post(
        ApiConstants.resumeBuilder,
        data: {
          'fullName': fullName,
          'email': email,
          'phone': phone,
          'summary': summary,
          'skills': skills,
          'experience': experience,
          'education': education,
        },
      );

      return response.data;
    } catch (e) {
      throw Exception(
        'Resume generation failed: $e',
      );
    }
  }
}