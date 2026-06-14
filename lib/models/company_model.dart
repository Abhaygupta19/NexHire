class CompanyModel {
  final String id;
  final String name;
  final String logo;
  final String industry;
  final String description;
  final String website;
  final String location;
  final int employeeCount;
  final double rating;
  final int totalReviews;
  final int openJobs;
  final bool isVerified;
  final List<String> benefits;

  const CompanyModel({
    required this.id,
    required this.name,
    required this.logo,
    required this.industry,
    required this.description,
    required this.website,
    required this.location,
    required this.employeeCount,
    required this.rating,
    required this.totalReviews,
    required this.openJobs,
    required this.isVerified,
    this.benefits = const [],
  });

  factory CompanyModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return CompanyModel(
      id: json['_id']?.toString() ?? '',
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      industry: json['industry'] ?? '',
      description: json['description'] ?? '',
      website: json['website'] ?? '',
      location: json['location'] ?? '',
      employeeCount:
      json['employeeCount'] ?? 0,
      rating:
      (json['rating'] ?? 0.0).toDouble(),
      totalReviews:
      json['totalReviews'] ?? 0,
      openJobs: json['openJobs'] ?? 0,
      isVerified:
      json['isVerified'] ?? false,
      benefits: List<String>.from(
        json['benefits'] ?? [],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'logo': logo,
      'industry': industry,
      'description': description,
      'website': website,
      'location': location,
      'employeeCount': employeeCount,
      'rating': rating,
      'totalReviews': totalReviews,
      'openJobs': openJobs,
      'isVerified': isVerified,
      'benefits': benefits,
    };
  }

  CompanyModel copyWith({
    String? id,
    String? name,
    String? logo,
    String? industry,
    String? description,
    String? website,
    String? location,
    int? employeeCount,
    double? rating,
    int? totalReviews,
    int? openJobs,
    bool? isVerified,
    List<String>? benefits,
  }) {
    return CompanyModel(
      id: id ?? this.id,
      name: name ?? this.name,
      logo: logo ?? this.logo,
      industry: industry ?? this.industry,
      description:
      description ?? this.description,
      website: website ?? this.website,
      location: location ?? this.location,
      employeeCount:
      employeeCount ??
          this.employeeCount,
      rating: rating ?? this.rating,
      totalReviews:
      totalReviews ??
          this.totalReviews,
      openJobs: openJobs ?? this.openJobs,
      isVerified:
      isVerified ?? this.isVerified,
      benefits: benefits ?? this.benefits,
    );
  }

  @override
  String toString() {
    return 'CompanyModel('
        'name: $name, '
        'industry: $industry, '
        'rating: $rating'
        ')';
  }
}