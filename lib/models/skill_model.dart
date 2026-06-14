class SkillModel {
  final String id;
  final String name;
  final String category;
  final int proficiency;
  final int yearsOfExperience;
  final bool isVerified;
  final bool isTrending;
  final String description;

  const SkillModel({
    required this.id,
    required this.name,
    required this.category,
    required this.proficiency,
    required this.yearsOfExperience,
    this.isVerified = false,
    this.isTrending = false,
    this.description = '',
  });

  factory SkillModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return SkillModel(
      id: json['_id']?.toString() ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      proficiency: json['proficiency'] ?? 0,
      yearsOfExperience:
      json['yearsOfExperience'] ?? 0,
      isVerified:
      json['isVerified'] ?? false,
      isTrending:
      json['isTrending'] ?? false,
      description:
      json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'category': category,
      'proficiency': proficiency,
      'yearsOfExperience':
      yearsOfExperience,
      'isVerified': isVerified,
      'isTrending': isTrending,
      'description': description,
    };
  }

  SkillModel copyWith({
    String? id,
    String? name,
    String? category,
    int? proficiency,
    int? yearsOfExperience,
    bool? isVerified,
    bool? isTrending,
    String? description,
  }) {
    return SkillModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      proficiency:
      proficiency ?? this.proficiency,
      yearsOfExperience:
      yearsOfExperience ??
          this.yearsOfExperience,
      isVerified:
      isVerified ?? this.isVerified,
      isTrending:
      isTrending ?? this.isTrending,
      description:
      description ?? this.description,
    );
  }

  @override
  String toString() {
    return 'SkillModel('
        'name: $name, '
        'category: $category, '
        'proficiency: $proficiency'
        ')';
  }
}