enum ApplicationStatus {
  applied,
  underReview,
  shortlisted,
  interviewScheduled,
  interviewCompleted,
  offered,
  hired,
  rejected,
}

class ApplicationModel {
  final String id;
  final String userId;
  final String jobId;

  final String jobTitle;
  final String companyName;
  final String companyLogo;

  final DateTime appliedDate;

  final ApplicationStatus status;

  final String resumeId;
  final String coverLetterId;

  final String notes;
  final DateTime? updatedAt;

  const ApplicationModel({
    required this.id,
    required this.userId,
    required this.jobId,
    required this.jobTitle,
    required this.companyName,
    required this.companyLogo,
    required this.appliedDate,
    required this.status,
    required this.resumeId,
    this.coverLetterId = '',
    this.notes = '',
    this.updatedAt,
  });

  factory ApplicationModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ApplicationModel(
      id: json['_id']?.toString() ?? '',
      userId: json['userId'] ?? '',
      jobId: json['jobId'] ?? '',
      jobTitle: json['jobTitle'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      appliedDate:
      json['appliedDate'] != null
          ? DateTime.parse(
        json['appliedDate'],
      )
          : DateTime.now(),
      status: _parseStatus(
        json['status'],
      ),
      resumeId: json['resumeId'] ?? '',
      coverLetterId:
      json['coverLetterId'] ?? '',
      notes: json['notes'] ?? '',
      updatedAt:
      json['updatedAt'] != null
          ? DateTime.parse(
        json['updatedAt'],
      )
          : null,
    );
  }

  static ApplicationStatus _parseStatus(
      String? status,
      ) {
    switch (status) {
      case 'underReview':
        return ApplicationStatus.underReview;

      case 'shortlisted':
        return ApplicationStatus.shortlisted;

      case 'interviewScheduled':
        return ApplicationStatus.interviewScheduled;

      case 'interviewCompleted':
        return ApplicationStatus.interviewCompleted;

      case 'offered':
        return ApplicationStatus.offered;

      case 'hired':
        return ApplicationStatus.hired;

      case 'rejected':
        return ApplicationStatus.rejected;

      default:
        return ApplicationStatus.applied;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'jobId': jobId,
      'jobTitle': jobTitle,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'appliedDate':
      appliedDate.toIso8601String(),
      'status': status.name,
      'resumeId': resumeId,
      'coverLetterId': coverLetterId,
      'notes': notes,
      'updatedAt':
      updatedAt?.toIso8601String(),
    };
  }

  ApplicationModel copyWith({
    String? id,
    String? userId,
    String? jobId,
    String? jobTitle,
    String? companyName,
    String? companyLogo,
    DateTime? appliedDate,
    ApplicationStatus? status,
    String? resumeId,
    String? coverLetterId,
    String? notes,
    DateTime? updatedAt,
  }) {
    return ApplicationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      jobId: jobId ?? this.jobId,
      jobTitle: jobTitle ?? this.jobTitle,
      companyName:
      companyName ?? this.companyName,
      companyLogo:
      companyLogo ?? this.companyLogo,
      appliedDate:
      appliedDate ?? this.appliedDate,
      status: status ?? this.status,
      resumeId:
      resumeId ?? this.resumeId,
      coverLetterId:
      coverLetterId ??
          this.coverLetterId,
      notes: notes ?? this.notes,
      updatedAt:
      updatedAt ?? this.updatedAt,
    );
  }

  bool get isRejected =>
      status == ApplicationStatus.rejected;

  bool get isHired =>
      status == ApplicationStatus.hired;

  bool get isInterviewStage =>
      status ==
          ApplicationStatus
              .interviewScheduled ||
          status ==
              ApplicationStatus
                  .interviewCompleted;

  @override
  String toString() {
    return 'ApplicationModel('
        'jobTitle: $jobTitle, '
        'companyName: $companyName, '
        'status: ${status.name}'
        ')';
  }
}