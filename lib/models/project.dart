class Project {
  final String id;
  final String title;
  final String shortDescription;
  final String longDescription;
  final List<String> techStack;
  final String? link;
  final List<String> images;

  Project({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.longDescription,
    required this.techStack,
    this.link,
    required this.images,
  });

  factory Project.fromJson(Map<String, dynamic> json) => Project(
    id: json['id'] as String,
    title: json['title'] as String,
    shortDescription: json['shortDescription'] as String,
    longDescription: json['longDescription'] as String,
    techStack: List<String>.from(json['techStack'] ?? []),
    link: json['link'] as String?,
    images: List<String>.from(json['images'] ?? []),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'shortDescription': shortDescription,
    'longDescription': longDescription,
    'techStack': techStack,
    'link': link,
    'images': images,
  };
}
