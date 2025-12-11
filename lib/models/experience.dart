class Experience {
  final String company;
  final String role;
  final String location;
  final String startDate;
  final String endDate;
  final bool isPresent;
  final List<String> responsibilities;

  Experience({
    required this.company,
    required this.role,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.isPresent,
    required this.responsibilities,
  });

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
    company: json['company'],
    role: json['role'],
    location: json['location'],
    startDate: json['startDate'],
    endDate: json['endDate'],
    isPresent: json['isPresent'] ?? false,
    responsibilities:
    List<String>.from(json['responsibilities'] ?? const []),
  );
}
