import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/job_model.dart';
import '../repositories/jobs_repository.dart';

final jobsRepositoryProvider = Provider((ref) => JobsRepository());

final jobsProvider = FutureProvider<List<JobModel>>((ref) async {
  return await ref.watch(jobsRepositoryProvider).getJobs();
});

final trendingJobsProvider = FutureProvider<List<JobModel>>((ref) async {
  return await ref.watch(jobsRepositoryProvider).getTrendingJobs();
});

final recommendedJobsProvider = FutureProvider<List<JobModel>>((ref) async {
  return await ref.watch(jobsRepositoryProvider).getRecommendedJobs();
});

final remoteJobsProvider = FutureProvider<List<JobModel>>((ref) async {
  return await ref.watch(jobsRepositoryProvider).getRemoteJobs();
});
