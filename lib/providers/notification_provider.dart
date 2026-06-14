import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/notification_model.dart';
import '../services/notification_service.dart';

final notificationServiceProvider = Provider((ref) => NotificationService());

final notificationProvider = StateNotifierProvider<NotificationNotifier, List<NotificationModel>>((ref) {
  return NotificationNotifier(ref.watch(notificationServiceProvider));
});

class NotificationNotifier extends StateNotifier<List<NotificationModel>> {
  NotificationNotifier(NotificationService service) : super([]) {
    _init();
  }

  Future<void> _init() async {
    // Initial notifications if any
  }

  void addNotification(NotificationModel notification) {
    state = [notification, ...state];
  }

  void markAsRead(String id) {
    state = [
      for (final n in state)
        if (n.id == id) n.copyWith(isRead: true) else n
    ];
  }
}
