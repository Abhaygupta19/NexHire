import '../models/job_model.dart';
import '../services/api_service.dart';
import '../config/constants/api_constants.dart';

class JobsRepository {
  final ApiService _apiService = ApiService();

  Future<List<JobModel>> getJobs() async {
    try {
      final response = await _apiService.get(ApiConstants.jobs);
      final data = response.data;
      if (data == null) return [];
      final List<dynamic> list = data is Map ? (data['data'] ?? []) : data;
      return list.map((job) => JobModel.fromJson(job as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception('Failed to fetch jobs: $e');
    }
  }

  Future<JobModel> getJobById(String jobId) async {
    try {
      final response = await _apiService.get('${ApiConstants.jobs}/$jobId');
      final data = response.data;
      if (data == null) throw Exception('Job not found');
      final jobData = data is Map ? (data['data'] ?? data) : data;
      return JobModel.fromJson(jobData as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to fetch job details: $e');
    }
  }

  Future<List<JobModel>> getRecommendedJobs() async {
    try {
      final response = await _apiService.get(ApiConstants.recommendedJobs);
      final data = response.data;
      if (data == null) return [];
      final List<dynamic> list = data is Map ? (data['data'] ?? []) : data;
      return list.map((job) => JobModel.fromJson(job as Map<String, dynamic>)).toList();
    } catch (e) {
      return []; // Return empty list instead of crashing
    }
  }

  Future<List<JobModel>> getTrendingJobs() async {
    try {
      final response = await _apiService.get(ApiConstants.trendingJobs);
      final data = response.data;
      if (data == null) return [];
      final List<dynamic> list = data is Map ? (data['data'] ?? []) : data;
      return list.map((job) => JobModel.fromJson(job as Map<String, dynamic>)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<JobModel>> getRemoteJobs() async {
    try {
      final response = await _apiService.get(ApiConstants.remoteJobs);
      final data = response.data;
      if (data == null) return [];
      final List<dynamic> list = data is Map ? (data['data'] ?? []) : data;
      return list.map((job) => JobModel.fromJson(job as Map<String, dynamic>)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> saveJob(String jobId) async {
    try {
      await _apiService.post(ApiConstants.saveJob, data: {'jobId': jobId});
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> applyJob({required String jobId, required String resumeId}) async {
    try {
      await _apiService.post(ApiConstants.applyJob, data: {'jobId': jobId, 'resumeId': resumeId});
      return true;
    } catch (e) {
      return false;
    }
  }
}
