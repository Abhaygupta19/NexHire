import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService();

  static final NotificationService instance = NotificationService();

  FirebaseMessaging? _messaging;
  FlutterLocalNotificationsPlugin? _localNotifications;

  Future<void> initialize() async {
    if (kIsWeb) {
      debugPrint("Notifications limited on web during dev.");
      return;
    }

    try {
      _messaging = FirebaseMessaging.instance;
      _localNotifications = FlutterLocalNotificationsPlugin();

      await _requestPermission();
      await _initializeLocalNotifications();
      await _setupFirebaseHandlers();

      final token = await _messaging?.getToken();
      debugPrint('FCM TOKEN: $token');
    } catch (e) {
      debugPrint("Notification initialization failed: $e");
    }
  }

  Future<void> _requestPermission() async {
    await _messaging?.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidSettings);

    await _localNotifications?.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );
  }

  Future<void> _setupFirebaseHandlers() async {
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationOpen);

    final initialMessage = await _messaging?.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationOpen(initialMessage);
    }
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    await showNotification(
      title: message.notification?.title ?? 'Notification',
      body: message.notification?.body ?? '',
      payload: jsonEncode(message.data),
    );
  }

  void _handleNotificationOpen(RemoteMessage message) {
    debugPrint('Notification Opened: ${message.data}');
  }

  void _onNotificationTap(NotificationResponse response) {
    debugPrint('Local Notification Tap: ${response.payload}');
  }

  Future<void> showNotification({required String title, required String body, String? payload}) async {
    const androidDetails = AndroidDetails(
      'job_channel',
      'Job Notifications',
      channelDescription: 'Job alerts and updates',
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);

    await _localNotifications?.show(
      DateTime.now().millisecondsSinceEpoch,
      title,
      body,
      details,
      payload: payload,
    );
  }

  Future<void> subscribeToTopic(String topic) async {
    await _messaging?.subscribeToTopic(topic);
  }

  Future<String?> getFcmToken() async {
    return await _messaging?.getToken();
  }
}

// Fix for missing class name if any
typedef AndroidDetails = AndroidNotificationDetails;
