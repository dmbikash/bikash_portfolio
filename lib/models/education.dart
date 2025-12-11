class Education {
  final String institution;
  final String degree;
  final String field;
  final String startYear;
  final String endYear;
  final String? description;

  Education({
    required this.institution,
    required this.degree,
    required this.field,
    required this.startYear,
    required this.endYear,
    this.description,
  });

  factory Education.fromJson(Map<String, dynamic> json) => Education(
    institution: json['institution'],
    degree: json['degree'],
    field: json['field'],
    startYear: json['startYear'],
    endYear: json['endYear'],
    description: json['description'],
  );
}
