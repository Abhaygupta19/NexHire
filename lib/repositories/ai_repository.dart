import '../services/ai_service.dart';

class AIRepository {
  final AIService _aiService = AIService.instance;

  Future<String> sendMessage(String message) async {
    return await _aiService.sendMessage(message);
  }

  Future<String> analyzeResume({required String resumeText}) async {
    return await _aiService.analyzeResume(resumeText: resumeText);
  }

  Future<String> generateCoverLetter({
    required String name,
    required String companyName,
    required String jobTitle,
    required String skills,
  }) async {
    return await _aiService.generateCoverLetter(
      candidateName: name,
      company: companyName,
      jobTitle: jobTitle,
      skills: skills,
    );
  }

  Future<String> generateInterviewQuestions({required String jobRole}) async {
    return await _aiService.generateInterviewQuestions(jobRole: jobRole);
  }

  Future<String> careerAdvice({required String profile}) async {
    return await _aiService.careerAdvice(profile: profile);
  }

  Future<String> skillGapAnalysis({required String currentSkills, required String targetRole}) async {
    return await _aiService.skillGapAnalysis(currentSkills: currentSkills, targetRole: targetRole);
  }

  Future<String> predictSalary({required String role, required String experience, required String location}) async {
    return await _aiService.salaryPrediction(role: role, experience: experience, location: location);
  }
}
