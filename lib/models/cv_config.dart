class CvConfig {
  final String cvUrl;

  CvConfig({required this.cvUrl});

  factory CvConfig.fromJson(Map<String, dynamic> json) =>
      CvConfig(cvUrl: json['cvUrl']);
}
