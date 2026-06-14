class ResumeModel {
  final String id;
  final String userId;
  final String resumeName;
  final String resumeUrl;
  final String fileType;
  final int atsScore;
  final List<String> strengths;
  final List<String> improvements;
  final List<String> missingSkills;
  final DateTime uploadedAt;
  final bool isDefault;

  const ResumeModel({
    required this.id,
    required this.userId,
    required this.resumeName,
    required this.resumeUrl,
    required this.fileType,
    required this.atsScore,
    this.strengths = const [],
    this.improvements = const [],
    this.missingSkills = const [],
    required this.uploadedAt,
    this.isDefault = false,
  });

  factory ResumeModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ResumeModel(
      id: json['_id']?.toString() ?? '',
      userId: json['userId'] ?? '',
      resumeName: json['resumeName'] ?? '',
      resumeUrl: json['resumeUrl'] ?? '',
      fileType: json['fileType'] ?? '',
      atsScore: json['atsScore'] ?? 0,
      strengths: List<String>.from(
        json['strengths'] ?? [],
      ),
      improvements: List<String>.from(
        json['improvements'] ?? [],
      ),
      missingSkills: List<String>.from(
        json['missingSkills'] ?? [],
      ),
      uploadedAt:
      json['uploadedAt'] != null
          ? DateTime.parse(
        json['uploadedAt'],
      )
          : DateTime.now(),
      isDefault:
      json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'resumeName': resumeName,
      'resumeUrl': resumeUrl,
      'fileType': fileType,
      'atsScore': atsScore,
      'strengths': strengths,
      'improvements': improvements,
      'missingSkills': missingSkills,
      'uploadedAt':
      uploadedAt.toIso8601String(),
      'isDefault': isDefault,
    };
  }

  ResumeModel copyWith({
    String? id,
    String? userId,
    String? resumeName,
    String? resumeUrl,
    String? fileType,
    int? atsScore,
    List<String>? strengths,
    List<String>? improvements,
    List<String>? missingSkills,
    DateTime? uploadedAt,
    bool? isDefault,
  }) {
    return ResumeModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      resumeName:
      resumeName ?? this.resumeName,
      resumeUrl:
      resumeUrl ?? this.resumeUrl,
      fileType: fileType ?? this.fileType,
      atsScore: atsScore ?? this.atsScore,
      strengths:
      strengths ?? this.strengths,
      improvements:
      improvements ??
          this.improvements,
      missingSkills:
      missingSkills ??
          this.missingSkills,
      uploadedAt:
      uploadedAt ?? this.uploadedAt,
      isDefault:
      isDefault ?? this.isDefault,
    );
  }

  @override
  String toString() {
    return 'ResumeModel('
        'resumeName: $resumeName, '
        'atsScore: $atsScore'
        ')';
  }
}