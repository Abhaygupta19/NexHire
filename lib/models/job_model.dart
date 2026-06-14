class JobModel {
  final String id;
  final String title;
  final String companyName;
  final String companyLogo;
  final String location;
  final String jobType;
  final String workMode;
  final String salary;
  final String description;
  final List<String> requirements;
  final List<String> skills;
  final String experienceLevel;
  final DateTime postedDate;
  final bool isSaved;
  final bool isApplied;
  final int matchPercentage;

  const JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.companyLogo,
    required this.location,
    required this.jobType,
    required this.workMode,
    required this.salary,
    required this.description,
    this.requirements = const [],
    this.skills = const [],
    required this.experienceLevel,
    required this.postedDate,
    this.isSaved = false,
    this.isApplied = false,
    this.matchPercentage = 0,
  });

  factory JobModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return JobModel(
      id: json['_id']?.toString() ?? '',
      title: json['title'] ?? '',
      companyName: json['companyName'] ?? '',
      companyLogo: json['companyLogo'] ?? '',
      location: json['location'] ?? '',
      jobType: json['jobType'] ?? '',
      workMode: json['workMode'] ?? '',
      salary: json['salary'] ?? '',
      description: json['description'] ?? '',
      requirements: List<String>.from(
        json['requirements'] ?? [],
      ),
      skills: List<String>.from(
        json['skills'] ?? [],
      ),
      experienceLevel:
      json['experienceLevel'] ?? '',
      postedDate:
      json['postedDate'] != null
          ? DateTime.parse(
        json['postedDate'],
      )
          : DateTime.now(),
      isSaved:
      json['isSaved'] ?? false,
      isApplied:
      json['isApplied'] ?? false,
      matchPercentage:
      json['matchPercentage'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'location': location,
      'jobType': jobType,
      'workMode': workMode,
      'salary': salary,
      'description': description,
      'requirements': requirements,
      'skills': skills,
      'experienceLevel': experienceLevel,
      'postedDate':
      postedDate.toIso8601String(),
      'isSaved': isSaved,
      'isApplied': isApplied,
      'matchPercentage': matchPercentage,
    };
  }

  JobModel copyWith({
    String? id,
    String? title,
    String? companyName,
    String? companyLogo,
    String? location,
    String? jobType,
    String? workMode,
    String? salary,
    String? description,
    List<String>? requirements,
    List<String>? skills,
    String? experienceLevel,
    DateTime? postedDate,
    bool? isSaved,
    bool? isApplied,
    int? matchPercentage,
  }) {
    return JobModel(
      id: id ?? this.id,
      title: title ?? this.title,
      companyName:
      companyName ?? this.companyName,
      companyLogo:
      companyLogo ?? this.companyLogo,
      location: location ?? this.location,
      jobType: jobType ?? this.jobType,
      workMode: workMode ?? this.workMode,
      salary: salary ?? this.salary,
      description:
      description ?? this.description,
      requirements:
      requirements ?? this.requirements,
      skills: skills ?? this.skills,
      experienceLevel:
      experienceLevel ??
          this.experienceLevel,
      postedDate:
      postedDate ?? this.postedDate,
      isSaved:
      isSaved ?? this.isSaved,
      isApplied:
      isApplied ?? this.isApplied,
      matchPercentage:
      matchPercentage ??
          this.matchPercentage,
    );
  }

  @override
  String toString() {
    return 'JobModel('
        'title: $title, '
        'company: $companyName'
        ')';
  }
}