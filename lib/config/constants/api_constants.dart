class ApiConstants {
  ApiConstants._();

// =========================
// Base URLs
// =========================

  static const String baseUrl =
      'https://api.nexhire.com/api';

  static const String socketUrl =
      'https://api.nexhire.com';

// =========================
// Timeout
// =========================

  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

// =========================
// Authentication APIs
// =========================

  static const String login =
      '/auth/login';

  static const String register =
      '/auth/register';

  static const String logout =
      '/auth/logout';

  static const String forgotPassword =
      '/auth/forgot-password';

  static const String resetPassword =
      '/auth/reset-password';

  static const String verifyOtp =
      '/auth/verify-otp';

  static const String refreshToken =
      '/auth/refresh-token';

  static const String googleLogin =
      '/auth/google-login';

  static const String linkedinLogin =
      '/auth/linkedin-login';

// =========================
// User APIs
// =========================

  static const String profile =
      '/users/profile';

  static const String updateProfile =
      '/users/update-profile';

  static const String uploadProfileImage =
      '/users/upload-image';

  static const String skills =
      '/users/skills';

  static const String education =
      '/users/education';

  static const String experience =
      '/users/experience';

// =========================
// Job APIs
// =========================

  static const String jobs =
      '/jobs';

  static const String jobDetails =
      '/jobs/details';

  static const String applyJob =
      '/jobs/apply';

  static const String saveJob =
      '/jobs/save';

  static const String savedJobs =
      '/jobs/saved';

  static const String appliedJobs =
      '/jobs/applied';

  static const String recommendedJobs =
      '/jobs/recommended';

  static const String trendingJobs =
      '/jobs/trending';

  static const String remoteJobs =
      '/jobs/remote';

// =========================
// Companies APIs
// =========================

  static const String companies =
      '/companies';

  static const String companyDetails =
      '/companies/details';

// =========================
// Resume APIs
// =========================

  static const String uploadResume =
      '/resume/upload';

  static const String resumeAnalysis =
      '/resume/analyze';

  static const String resumeTemplates =
      '/resume/templates';

// =========================
// AI APIs (Groq)
// =========================

  static const String aiChat =
      '/ai/chat';

  static const String careerAdvisor =
      '/ai/career-advisor';

  static const String resumeBuilder =
      '/ai/resume-builder';

  static const String coverLetter =
      '/ai/cover-letter';

  static const String interviewQuestions =
      '/ai/interview-questions';

  static const String mockInterview =
      '/ai/mock-interview';

  static const String salaryPredictor =
      '/ai/salary-predictor';

  static const String skillGapAnalysis =
      '/ai/skill-gap-analysis';

  static const String careerRoadmap =
      '/ai/career-roadmap';

  static const String jobRecommendations =
      '/ai/job-recommendations';

// =========================
// Courses APIs
// =========================

  static const String courses =
      '/courses';

  static const String courseDetails =
      '/courses/details';

  static const String certifications =
      '/courses/certifications';

// =========================
// Notifications APIs
// =========================

  static const String notifications =
      '/notifications';

  static const String markAsRead =
      '/notifications/read';

  static const String clearNotifications =
      '/notifications/clear';

// =========================
// Analytics APIs
// =========================

  static const String dashboardStats =
      '/analytics/dashboard';

  static const String careerStats =
      '/analytics/career';

  static const String applicationStats =
      '/analytics/applications';

// =========================
// Settings APIs
// =========================

  static const String settings =
      '/settings';

  static const String updateSettings =
      '/settings/update';

// =========================
// Branding APIs
// =========================

  static const String appBranding = '/branding';
  static const String appLogo = '/branding/logo';
  static const String appTheme = '/branding/theme';

// =========================
// Headers
// =========================

  static const String authorization =
      'Authorization';

  static const String contentType =
      'Content-Type';

  static const String applicationJson =
      'application/json';

  static const String bearer =
      'Bearer';
}