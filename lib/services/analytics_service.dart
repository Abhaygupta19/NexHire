import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'storage_service.dart';

class AnalyticsService {
  AnalyticsService._();

  static final AnalyticsService instance =
  AnalyticsService._();

  static const String _eventsKey =
      'analytics_events';

  // ==========================
  // LOG EVENT
  // ==========================

  Future<void> logEvent({
    required String eventName,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      final events = await getEvents();

      events.add({
        'eventName': eventName,
        'parameters': parameters ?? {},
        'timestamp':
        DateTime.now().toIso8601String(),
      });

      await StorageService.instance
          .setString(
        _eventsKey,
        jsonEncode(events),
      );

      debugPrint(
        'Analytics Event: $eventName',
      );
    } catch (e) {
      debugPrint(
        'Analytics Error: $e',
      );
    }
  }

  // ==========================
  // GET EVENTS
  // ==========================

  Future<List<Map<String, dynamic>>>
  getEvents() async {
    try {
      final data = StorageService.instance
          .getString(_eventsKey);

      if (data == null) return [];

      final List<dynamic> decoded =
      jsonDecode(data);

      return decoded
          .map(
            (e) =>
        Map<String, dynamic>.from(e),
      )
          .toList();
    } catch (_) {
      return [];
    }
  }

  // ==========================
  // CLEAR EVENTS
  // ==========================

  Future<void> clearEvents() async {
    await StorageService.instance
        .remove(_eventsKey);
  }

  // ==========================
  // USER AUTH EVENTS
  // ==========================

  Future<void> loginEvent(
      String userId,
      ) async {
    await logEvent(
      eventName: 'login',
      parameters: {
        'userId': userId,
      },
    );
  }

  Future<void> logoutEvent(
      String userId,
      ) async {
    await logEvent(
      eventName: 'logout',
      parameters: {
        'userId': userId,
      },
    );
  }

  Future<void> signupEvent(
      String userId,
      ) async {
    await logEvent(
      eventName: 'signup',
      parameters: {
        'userId': userId,
      },
    );
  }

  // ==========================
  // JOB EVENTS
  // ==========================

  Future<void> viewJob(
      String jobId,
      ) async {
    await logEvent(
      eventName: 'view_job',
      parameters: {
        'jobId': jobId,
      },
    );
  }

  Future<void> saveJob(
      String jobId,
      ) async {
    await logEvent(
      eventName: 'save_job',
      parameters: {
        'jobId': jobId,
      },
    );
  }

  Future<void> applyJob(
      String jobId,
      ) async {
    await logEvent(
      eventName: 'apply_job',
      parameters: {
        'jobId': jobId,
      },
    );
  }

  // ==========================
  // RESUME EVENTS
  // ==========================

  Future<void> uploadResume(
      String resumeId,
      ) async {
    await logEvent(
      eventName: 'upload_resume',
      parameters: {
        'resumeId': resumeId,
      },
    );
  }

  Future<void> analyzeResume(
      String resumeId,
      ) async {
    await logEvent(
      eventName: 'analyze_resume',
      parameters: {
        'resumeId': resumeId,
      },
    );
  }

  // ==========================
  // AI EVENTS
  // ==========================

  Future<void> aiChatUsed() async {
    await logEvent(
      eventName: 'ai_chat',
    );
  }

  Future<void> careerAdviceUsed()
  async {
    await logEvent(
      eventName: 'career_advice',
    );
  }

  Future<void> interviewPrepUsed()
  async {
    await logEvent(
      eventName: 'interview_prep',
    );
  }

  Future<void> salaryPredictorUsed()
  async {
    await logEvent(
      eventName: 'salary_predictor',
    );
  }

  // ==========================
  // SCREEN TRACKING
  // ==========================

  Future<void> screenView(
      String screenName,
      ) async {
    await logEvent(
      eventName: 'screen_view',
      parameters: {
        'screen': screenName,
      },
    );
  }

  // ==========================
  // FEEDBACK
  // ==========================

  Future<void> submitFeedback(
      int rating,
      ) async {
    await logEvent(
      eventName: 'feedback',
      parameters: {
        'rating': rating,
      },
    );
  }

  // ==========================
  // APP OPEN
  // ==========================

  Future<void> appOpened() async {
    await logEvent(
      eventName: 'app_open',
    );
  }

  // ==========================
  // TOTAL EVENT COUNT
  // ==========================

  Future<int> totalEvents() async {
    final events = await getEvents();
    return events.length;
  }

  // ==========================
  // EVENT COUNT BY NAME
  // ==========================

  Future<int> getEventCount(
      String eventName,
      ) async {
    final events = await getEvents();

    return events
        .where(
          (event) =>
      event['eventName'] ==
          eventName,
    )
        .length;
  }
}