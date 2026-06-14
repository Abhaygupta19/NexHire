import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'ai_service.dart';

class ChatMessage {
  final String id;
  final String message;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.message,
    required this.isUser,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'message': message,
      'isUser': isUser,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? '',
      message: json['message'] ?? '',
      isUser: json['isUser'] ?? false,
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class ChatService {
  static const String _chatKey = 'chat_history';
  final AIService _aiService = AIService.instance;

  Future<ChatMessage> sendMessage(String userMessage) async {
    try {
      final aiResponse = await _aiService.sendMessage(userMessage);
      final aiMessage = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        message: aiResponse,
        isUser: false,
        timestamp: DateTime.now(),
      );
      await saveMessage(aiMessage);
      return aiMessage;
    } catch (e) {
      throw Exception('Chat error: $e');
    }
  }

  Future<void> saveMessage(ChatMessage message) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getChatHistory();
    history.add(message);
    final encoded = history.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_chatKey, encoded);
  }

  Future<void> saveUserMessage(String text) async {
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      message: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    await saveMessage(message);
  }

  Future<List<ChatMessage>> getChatHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_chatKey) ?? [];
    return data.map((e) => ChatMessage.fromJson(jsonDecode(e))).toList();
  }

  Future<void> clearChat() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_chatKey);
  }

  Future<String> careerAdvisor(String profile) async {
    return await _aiService.careerAdvice(profile: profile);
  }

  Future<String> resumeAnalyzer(String resumeText) async {
    return await _aiService.analyzeResume(resumeText: resumeText);
  }

  Future<String> interviewCoach(String role) async {
    return await _aiService.generateInterviewQuestions(jobRole: role);
  }

  Future<String> salaryAdvisor({required String role, required String experience, required String location}) async {
    return await _aiService.salaryPrediction(role: role, experience: experience, location: location);
  }

  Future<String> skillGapAnalysis({required String skills, required String targetRole}) async {
    return await _aiService.skillGapAnalysis(currentSkills: skills, targetRole: targetRole);
  }
}
