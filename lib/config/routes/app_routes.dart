import 'package:flutter/material.dart';

import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/signup_screen.dart';
import '../../screens/auth/forgot_password_screen.dart';
import '../../screens/auth/otp_verification.dart';
import '../../screens/dashboard/dashboard_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/jobs/jobs_screen.dart';
import '../../screens/jobs/job_details_screen.dart';
import '../../screens/jobs/recommended_jobs_screen.dart';
import '../../screens/jobs/trending_jobs_screen.dart';
import '../../screens/jobs/remote_jobs_screen.dart';
import '../../screens/ai_features/ai_chat_screen.dart';
import '../../screens/ai_features/resume_analyser_screen.dart';
import '../../screens/ai_features/resume_builder_screen.dart';
import '../../screens/ai_features/cover_letter_generator_screen.dart';
import '../../screens/ai_features/mock_interview_screen.dart';
import '../../screens/ai_features/salary_predictor_screen.dart';
import '../../screens/ai_features/career_path_screen.dart';
import '../../screens/ai_features/skill_gap_screen.dart';
import '../../screens/ai_features/career_advisor_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/profile/edit_profile_screen.dart';
import '../../screens/profile/skills_screen.dart';
import '../../screens/profile/experience_screen.dart';
import '../../screens/profile/education_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/notifications/notifications_screen.dart';
import '../../screens/companies/companies_screen.dart';
import '../../screens/companies/company_details_screen.dart';
import '../../screens/learning/courses_screen.dart';
import '../../screens/learning/course_details_screen.dart';
import '../../screens/learning/certifications_screen.dart';
import '../../screens/main_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String dashboard = '/dashboard';
  static const String main = '/main';
  static const String home = '/home';
  static const String jobs = '/jobs';
  static const String jobDetails = '/job-details';
  static const String recommendedJobs = '/recommended-jobs';
  static const String trendingJobs = '/trending-jobs';
  static const String remoteJobs = '/remote-jobs';
  static const String aiChat = '/ai-chat';
  static const String resumeAnalyser = '/resume-analyser';
  static const String resumeBuilder = '/resume-builder';
  static const String coverLetterGenerator = '/cover-letter-generator';
  static const String mockInterview = '/mock-interview';
  static const String salaryPredictor = '/salary-predictor';
  static const String careerPath = '/career-path';
  static const String skillGap = '/skill-gap';
  static const String careerAdvisor = '/career-advisor';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String skills = '/skills';
  static const String experience = '/experience';
  static const String education = '/education';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String companies = '/companies';
  static const String companyDetails = '/company-details';
  static const String courses = '/courses';
  static const String courseDetails = '/course-details';
  static const String certifications = '/certifications';

  static Map<String, WidgetBuilder> get routes => {
    splash: (context) => const SplashScreen(),
    onboarding: (context) => const OnboardingScreen(),
    login: (context) => const LoginScreen(),
    signup: (context) => const SignupScreen(),
    forgotPassword: (context) => const ForgotPasswordScreen(),
    otpVerification: (context) => const OtpVerificationScreen(),
    dashboard: (context) => const DashboardScreen(),
    main: (context) => const MainScreen(),
    home: (context) => const HomeScreen(),
    jobDetails: (context) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      return JobDetailsScreen(job: args ?? {});
    },
    recommendedJobs: (context) => const RecommendedJobsScreen(),
    trendingJobs: (context) => const TrendingJobsScreen(),
    remoteJobs: (context) => const RemoteJobsScreen(),
    aiChat: (context) => const AiChatScreen(),
    resumeAnalyser: (context) => const ResumeAnalyzerScreen(),
    resumeBuilder: (context) => const ResumeBuilderScreen(),
    coverLetterGenerator: (context) => const CoverLetterGeneratorScreen(),
    mockInterview: (context) => const MockInterviewScreen(),
    salaryPredictor: (context) => const SalaryPredictorScreen(),
    careerPath: (context) => const CareerPathScreen(),
    skillGap: (context) => const SkillGapScreen(),
    careerAdvisor: (context) => const CareerAdvisorScreen(),
    profile: (context) => const ProfileScreen(),
    editProfile: (context) => const EditProfileScreen(),
    skills: (context) => const SkillsScreen(),
    experience: (context) => const ExperienceScreen(),
    education: (context) => const EducationScreen(),
    settings: (context) => const SettingsScreen(),
    notifications: (context) => const NotificationsScreen(),
    companies: (context) => const CompaniesScreen(),
    companyDetails: (context) => const CompanyDetailsScreen(),
    courses: (context) => const CoursesScreen(),
    courseDetails: (context) => const CourseDetailsScreen(),
    certifications: (context) => const CertificationsScreen(),
  };

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final builder = routes[settings.name ?? splash];
    return MaterialPageRoute(
      builder: builder ?? (context) => const SplashScreen(),
      settings: settings,
    );
  }
}
