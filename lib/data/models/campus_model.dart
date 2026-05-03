class CampusModel {
  final String id;
  final String name;
  final String slug;
  final String emailDomain;
  final String? logoUrl;
  final String? bannerUrl;
  final String? city;
  final String? country;
  final bool isActive;
  final DateTime createdAt;

  CampusModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.emailDomain,
    this.logoUrl,
    this.bannerUrl,
    this.city,
    this.country,
    this.isActive = true,
    required this.createdAt,
  });

  factory CampusModel.fromJson(Map<String, dynamic> json) {
    return CampusModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      emailDomain: json['email_domain'],
      logoUrl: json['logo_url'],
      bannerUrl: json['banner_url'],
      city: json['city'],
      country: json['country'],
      isActive: json['is_active'] ?? true,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'email_domain': emailDomain,
      'logo_url': logoUrl,
      'banner_url': bannerUrl,
      'city': city,
      'country': country,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
