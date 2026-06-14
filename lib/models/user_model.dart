class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? profileImage;
  final String? headline;
  final String? location;
  final List<String> skills;
  final int experienceYears;
  final String? resumeUrl;
  final bool isVerified;
  final int careerScore;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.profileImage,
    this.headline,
    this.location,
    this.skills = const [],
    this.experienceYears = 0,
    this.resumeUrl,
    this.isVerified = false,
    this.careerScore = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id']?.toString() ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'],
      profileImage: json['profileImage'],
      headline: json['headline'],
      location: json['location'],
      skills: List<String>.from(
        json['skills'] ?? [],
      ),
      experienceYears:
      json['experienceYears'] ?? 0,
      resumeUrl: json['resumeUrl'],
      isVerified:
      json['isVerified'] ?? false,
      careerScore:
      json['careerScore'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'headline': headline,
      'location': location,
      'skills': skills,
      'experienceYears': experienceYears,
      'resumeUrl': resumeUrl,
      'isVerified': isVerified,
      'careerScore': careerScore,
    };
  }

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profileImage,
    String? headline,
    String? location,
    List<String>? skills,
    int? experienceYears,
    String? resumeUrl,
    bool? isVerified,
    int? careerScore,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber:
      phoneNumber ?? this.phoneNumber,
      profileImage:
      profileImage ?? this.profileImage,
      headline: headline ?? this.headline,
      location: location ?? this.location,
      skills: skills ?? this.skills,
      experienceYears:
      experienceYears ??
          this.experienceYears,
      resumeUrl:
      resumeUrl ?? this.resumeUrl,
      isVerified:
      isVerified ?? this.isVerified,
      careerScore:
      careerScore ?? this.careerScore,
    );
  }

  @override
  String toString() {
    return 'UserModel('
        'id: $id, '
        'fullName: $fullName, '
        'email: $email'
        ')';
  }
}