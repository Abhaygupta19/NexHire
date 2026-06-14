enum NotificationType {
  jobAlert,
  applicationUpdate,
  interviewReminder,
  aiRecommendation,
  courseRecommendation,
  system,
}

class NotificationModel {
  final String id;
  final String title;
  final String message;

  final NotificationType type;

  final bool isRead;

  final String? imageUrl;
  final String? actionRoute;
  final String? referenceId;

  final DateTime createdAt;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    this.isRead = false,
    this.imageUrl,
    this.actionRoute,
    this.referenceId,
  });

  factory NotificationModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return NotificationModel(
      id: json['_id']?.toString() ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: _parseType(
        json['type'],
      ),
      isRead: json['isRead'] ?? false,
      imageUrl: json['imageUrl'],
      actionRoute: json['actionRoute'],
      referenceId: json['referenceId'],
      createdAt:
      json['createdAt'] != null
          ? DateTime.parse(
        json['createdAt'],
      )
          : DateTime.now(),
    );
  }

  static NotificationType _parseType(
      String? type,
      ) {
    switch (type) {
      case 'applicationUpdate':
        return NotificationType.applicationUpdate;

      case 'interviewReminder':
        return NotificationType.interviewReminder;

      case 'aiRecommendation':
        return NotificationType.aiRecommendation;

      case 'courseRecommendation':
        return NotificationType.courseRecommendation;

      case 'system':
        return NotificationType.system;

      default:
        return NotificationType.jobAlert;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'message': message,
      'type': type.name,
      'isRead': isRead,
      'imageUrl': imageUrl,
      'actionRoute': actionRoute,
      'referenceId': referenceId,
      'createdAt':
      createdAt.toIso8601String(),
    };
  }

  NotificationModel copyWith({
    String? id,
    String? title,
    String? message,
    NotificationType? type,
    bool? isRead,
    String? imageUrl,
    String? actionRoute,
    String? referenceId,
    DateTime? createdAt,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      imageUrl: imageUrl ?? this.imageUrl,
      actionRoute:
      actionRoute ?? this.actionRoute,
      referenceId:
      referenceId ?? this.referenceId,
      createdAt:
      createdAt ?? this.createdAt,
    );
  }

  bool get unread => !isRead;

  @override
  String toString() {
    return 'NotificationModel('
        'title: $title, '
        'type: ${type.name}, '
        'isRead: $isRead'
        ')';
  }
}