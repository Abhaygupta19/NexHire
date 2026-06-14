class CourseModel {
  final String id;
  final String title;
  final String instructor;
  final String platform;
  final String thumbnail;
  final String description;
  final String category;
  final double rating;
  final int enrolledStudents;
  final int durationHours;
  final bool isCertified;
  final bool isRecommended;
  final int progress;
  final List<String> skills;

  const CourseModel({
    required this.id,
    required this.title,
    required this.instructor,
    required this.platform,
    required this.thumbnail,
    required this.description,
    required this.category,
    required this.rating,
    required this.enrolledStudents,
    required this.durationHours,
    this.isCertified = false,
    this.isRecommended = false,
    this.progress = 0,
    this.skills = const [],
  });

  factory CourseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return CourseModel(
      id: json['_id']?.toString() ?? '',
      title: json['title'] ?? '',
      instructor: json['instructor'] ?? '',
      platform: json['platform'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      rating:
      (json['rating'] ?? 0.0).toDouble(),
      enrolledStudents:
      json['enrolledStudents'] ?? 0,
      durationHours:
      json['durationHours'] ?? 0,
      isCertified:
      json['isCertified'] ?? false,
      isRecommended:
      json['isRecommended'] ?? false,
      progress: json['progress'] ?? 0,
      skills: List<String>.from(
        json['skills'] ?? [],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'instructor': instructor,
      'platform': platform,
      'thumbnail': thumbnail,
      'description': description,
      'category': category,
      'rating': rating,
      'enrolledStudents': enrolledStudents,
      'durationHours': durationHours,
      'isCertified': isCertified,
      'isRecommended': isRecommended,
      'progress': progress,
      'skills': skills,
    };
  }

  CourseModel copyWith({
    String? id,
    String? title,
    String? instructor,
    String? platform,
    String? thumbnail,
    String? description,
    String? category,
    double? rating,
    int? enrolledStudents,
    int? durationHours,
    bool? isCertified,
    bool? isRecommended,
    int? progress,
    List<String>? skills,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      instructor:
      instructor ?? this.instructor,
      platform: platform ?? this.platform,
      thumbnail:
      thumbnail ?? this.thumbnail,
      description:
      description ?? this.description,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      enrolledStudents:
      enrolledStudents ??
          this.enrolledStudents,
      durationHours:
      durationHours ??
          this.durationHours,
      isCertified:
      isCertified ?? this.isCertified,
      isRecommended:
      isRecommended ??
          this.isRecommended,
      progress:
      progress ?? this.progress,
      skills: skills ?? this.skills,
    );
  }

  @override
  String toString() {
    return 'CourseModel('
        'title: $title, '
        'platform: $platform, '
        'rating: $rating'
        ')';
  }
}