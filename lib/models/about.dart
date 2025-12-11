class AboutInfo {
  final String aboutText;
  final List<String> skills;

  AboutInfo({
    required this.aboutText,
    required this.skills,
  });

  factory AboutInfo.fromJson(Map<String, dynamic> json) => AboutInfo(
    aboutText: json['aboutText'] as String,
    skills: List<String>.from(json['skills'] ?? []),
  );

  Map<String, dynamic> toJson() => {
    'aboutText': aboutText,
    'skills': skills,
  };
}
