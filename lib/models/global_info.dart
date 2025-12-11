class GlobalInfo {
  final String name;
  final String role;
  final String tagline;
  final String location;
  final String email;
  final String profileImageUrl;
  final Map<String, String> socials; // platform -> url

  GlobalInfo({
    required this.name,
    required this.role,
    required this.tagline,
    required this.location,
    required this.email,
    required this.profileImageUrl,
    required this.socials,
  });

  factory GlobalInfo.fromJson(Map<String, dynamic> json) {
    return GlobalInfo(
      name: json['name'] as String,
      role: json['role'] as String,
      tagline: json['tagline'] as String,
      location: json['location'] as String,
      email: json['email'] as String,
      profileImageUrl: json['profileImageUrl'] as String,
      socials: Map<String, String>.from(json['socials'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'role': role,
    'tagline': tagline,
    'location': location,
    'email': email,
    'profileImageUrl': profileImageUrl,
    'socials': socials,
  };
}
