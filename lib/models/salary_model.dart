class SalaryModel {
  final String id;
  final String jobTitle;
  final String location;
  final String experienceLevel;
  final String industry;

  final double minimumSalary;
  final double averageSalary;
  final double maximumSalary;

  final String currency;
  final int demandScore;
  final double growthRate;

  final List<String> topSkills;
  final DateTime lastUpdated;

  const SalaryModel({
    required this.id,
    required this.jobTitle,
    required this.location,
    required this.experienceLevel,
    required this.industry,
    required this.minimumSalary,
    required this.averageSalary,
    required this.maximumSalary,
    required this.currency,
    required this.demandScore,
    required this.growthRate,
    this.topSkills = const [],
    required this.lastUpdated,
  });

  factory SalaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return SalaryModel(
      id: json['_id']?.toString() ?? '',
      jobTitle: json['jobTitle'] ?? '',
      location: json['location'] ?? '',
      experienceLevel:
      json['experienceLevel'] ?? '',
      industry: json['industry'] ?? '',
      minimumSalary:
      (json['minimumSalary'] ?? 0)
          .toDouble(),
      averageSalary:
      (json['averageSalary'] ?? 0)
          .toDouble(),
      maximumSalary:
      (json['maximumSalary'] ?? 0)
          .toDouble(),
      currency: json['currency'] ?? 'INR',
      demandScore:
      json['demandScore'] ?? 0,
      growthRate:
      (json['growthRate'] ?? 0)
          .toDouble(),
      topSkills: List<String>.from(
        json['topSkills'] ?? [],
      ),
      lastUpdated:
      json['lastUpdated'] != null
          ? DateTime.parse(
        json['lastUpdated'],
      )
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'jobTitle': jobTitle,
      'location': location,
      'experienceLevel': experienceLevel,
      'industry': industry,
      'minimumSalary': minimumSalary,
      'averageSalary': averageSalary,
      'maximumSalary': maximumSalary,
      'currency': currency,
      'demandScore': demandScore,
      'growthRate': growthRate,
      'topSkills': topSkills,
      'lastUpdated':
      lastUpdated.toIso8601String(),
    };
  }

  SalaryModel copyWith({
    String? id,
    String? jobTitle,
    String? location,
    String? experienceLevel,
    String? industry,
    double? minimumSalary,
    double? averageSalary,
    double? maximumSalary,
    String? currency,
    int? demandScore,
    double? growthRate,
    List<String>? topSkills,
    DateTime? lastUpdated,
  }) {
    return SalaryModel(
      id: id ?? this.id,
      jobTitle:
      jobTitle ?? this.jobTitle,
      location:
      location ?? this.location,
      experienceLevel:
      experienceLevel ??
          this.experienceLevel,
      industry:
      industry ?? this.industry,
      minimumSalary:
      minimumSalary ??
          this.minimumSalary,
      averageSalary:
      averageSalary ??
          this.averageSalary,
      maximumSalary:
      maximumSalary ??
          this.maximumSalary,
      currency:
      currency ?? this.currency,
      demandScore:
      demandScore ?? this.demandScore,
      growthRate:
      growthRate ?? this.growthRate,
      topSkills:
      topSkills ?? this.topSkills,
      lastUpdated:
      lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  String toString() {
    return 'SalaryModel('
        'jobTitle: $jobTitle, '
        'averageSalary: $averageSalary '
        '$currency'
        ')';
  }
}