import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AIService {
  AIService._();

  static final AIService instance = AIService._();

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.groq.com/openai/v1',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  String get _apiKey =>
      dotenv.env['GROQ_API_KEY'] ?? '';

  static const String _model =
      'llama-3.3-70b-versatile';

  Map<String, String> get _headers => {
    'Authorization': 'Bearer $_apiKey',
    'Content-Type': 'application/json',
  };

  Future<String> sendMessage(
      String message,
      ) async {
    try {
      final response = await _dio.post(
        '/chat/completions',
        options: Options(headers: _headers),
        data: {
          "model": _model,
          "messages": [
            {
              "role": "system",
              "content":
              "You are an expert AI career advisor and job finder assistant."
            },
            {
              "role": "user",
              "content": message
            }
          ],
          "temperature": 0.7,
          "max_tokens": 1500,
        },
      );

      return response.data['choices'][0]
      ['message']['content'] ??
          '';
    } catch (e) {
      throw Exception(
        'AI Chat Error: $e',
      );
    }
  }

  Future<String> careerAdvice({
    required String profile,
  }) async {
    return sendMessage(
      '''
Analyze this profile and provide career advice:

$profile

Provide:
1. Career Suggestions
2. Missing Skills
3. Learning Path
4. Best Job Roles
5. Salary Growth Potential
''',
    );
  }

  Future<String> analyzeResume({
    required String resumeText,
  }) async {
    return sendMessage(
      '''
Analyze this resume:

$resumeText

Provide:
1. ATS Score out of 100
2. Strengths
3. Weaknesses
4. Missing Skills
5. Improvement Suggestions
''',
    );
  }

  Future<String> generateCoverLetter({
    required String jobTitle,
    required String company,
    required String candidateName,
    required String skills,
  }) async {
    return sendMessage(
      '''
Create a professional cover letter.

Candidate:
$candidateName

Job Title:
$jobTitle

Company:
$company

Skills:
$skills
''',
    );
  }

  Future<String> generateInterviewQuestions({
    required String jobRole,
  }) async {
    return sendMessage(
      '''
Generate 20 interview questions for:

$jobRole

Include:
- Technical Questions
- HR Questions
- Scenario Questions
- Answers
''',
    );
  }

  Future<String> salaryPrediction({
    required String role,
    required String experience,
    required String location,
  }) async {
    return sendMessage(
      '''
Predict salary for:

Role: $role
Experience: $experience
Location: $location

Provide:
1. Minimum Salary
2. Average Salary
3. Maximum Salary
4. Growth Opportunities
''',
    );
  }

  Future<String> skillGapAnalysis({
    required String currentSkills,
    required String targetRole,
  }) async {
    return sendMessage(
      '''
Current Skills:
$currentSkills

Target Role:
$targetRole

Provide:
1. Missing Skills
2. Learning Resources
3. Roadmap
4. Timeline
''',
    );
  }

  Future<String> jobRecommendation({
    required String profile,
  }) async {
    return sendMessage(
      '''
Based on this profile:

$profile

Recommend:
1. Top Job Roles
2. Matching Percentage
3. Required Skills
4. Expected Salary
5. Career Path
''',
    );
  }

  Future<List<Map<String, dynamic>>>
  chatHistorySummary(
      List<Map<String, dynamic>> messages,
      ) async {
    try {
      final response = await _dio.post(
        '/chat/completions',
        options: Options(headers: _headers),
        data: {
          "model": _model,
          "messages": [
            {
              "role": "system",
              "content":
              "Summarize conversation."
            },
            {
              "role": "user",
              "content":
              jsonEncode(messages)
            }
          ]
        },
      );

      return [
        {
          "summary": response
              .data['choices'][0]
          ['message']['content']
        }
      ];
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}