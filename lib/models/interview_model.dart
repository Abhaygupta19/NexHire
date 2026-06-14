enum InterviewStatus {
  scheduled,
  completed,
  cancelled,
  pending,
}

class InterviewModel {
  final String id;
  final String jobId;
  final String companyName;
  final String jobTitle;

  final DateTime interviewDate;
  final String interviewType;

  final String interviewerName;
  final String meetingLink;

  final InterviewStatus status;

  final int score;
  final String feedback;

  final List<String> strengths;
  final List<String> improvements;
  final List<String> questions;

  const InterviewModel({
    required this.id,
    required this.jobId,
    required this.companyName,
    required this.jobTitle,
    required this.interviewDate,
    required this.interviewType,
    required this.interviewerName,
    required this.meetingLink,
    required this.status,
    this.score = 0,
    this.feedback = '',
    this.strengths = const [],
    this.improvements = const [],
    this.questions = const [],
  });

  factory InterviewModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return InterviewModel(
      id: json['_id']?.toString() ?? '',
      jobId: json['jobId'] ?? '',
      companyName: json['companyName'] ?? '',
      jobTitle: json['jobTitle'] ?? '',
      interviewDate:
      json['interviewDate'] != null
          ? DateTime.parse(
        json['interviewDate'],
      )
          : DateTime.now(),
      interviewType:
      json['interviewType'] ?? '',
      interviewerName:
      json['interviewerName'] ?? '',
      meetingLink:
      json['meetingLink'] ?? '',
      status: _parseStatus(
        json['status'],
      ),
      score: json['score'] ?? 0,
      feedback: json['feedback'] ?? '',
      strengths: List<String>.from(
        json['strengths'] ?? [],
      ),
      improvements: List<String>.from(
        json['improvements'] ?? [],
      ),
      questions: List<String>.from(
        json['questions'] ?? [],
      ),
    );
  }

  static InterviewStatus _parseStatus(
      String? status,
      ) {
    switch (status) {
      case 'completed':
        return InterviewStatus.completed;

      case 'cancelled':
        return InterviewStatus.cancelled;

      case 'pending':
        return InterviewStatus.pending;

      default:
        return InterviewStatus.scheduled;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'jobId': jobId,
      'companyName': companyName,
      'jobTitle': jobTitle,
      'interviewDate':
      interviewDate.toIso8601String(),
      'interviewType': interviewType,
      'interviewerName': interviewerName,
      'meetingLink': meetingLink,
      'status': status.name,
      'score': score,
      'feedback': feedback,
      'strengths': strengths,
      'improvements': improvements,
      'questions': questions,
    };
  }

  InterviewModel copyWith({
    String? id,
    String? jobId,
    String? companyName,
    String? jobTitle,
    DateTime? interviewDate,
    String? interviewType,
    String? interviewerName,
    String? meetingLink,
    InterviewStatus? status,
    int? score,
    String? feedback,
    List<String>? strengths,
    List<String>? improvements,
    List<String>? questions,
  }) {
    return InterviewModel(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      companyName:
      companyName ?? this.companyName,
      jobTitle:
      jobTitle ?? this.jobTitle,
      interviewDate:
      interviewDate ??
          this.interviewDate,
      interviewType:
      interviewType ??
          this.interviewType,
      interviewerName:
      interviewerName ??
          this.interviewerName,
      meetingLink:
      meetingLink ??
          this.meetingLink,
      status: status ?? this.status,
      score: score ?? this.score,
      feedback:
      feedback ?? this.feedback,
      strengths:
      strengths ?? this.strengths,
      improvements:
      improvements ??
          this.improvements,
      questions:
      questions ?? this.questions,
    );
  }

  bool get isCompleted =>
      status == InterviewStatus.completed;

  bool get isScheduled =>
      status == InterviewStatus.scheduled;

  bool get isPending =>
      status == InterviewStatus.pending;

  @override
  String toString() {
    return 'InterviewModel('
        'companyName: $companyName, '
        'jobTitle: $jobTitle, '
        'status: ${status.name}'
        ')';
  }
}