class BoardModel {
  final String id;
  final String campusId;
  final String name;
  final String slug;
  final String? description;
  final String? category;
  final String iconEmoji;
  final String? bannerUrl;
  final int memberCount;
  final bool isOfficial;
  final bool isPrivate;
  final String? createdBy;
  final DateTime createdAt;

  BoardModel({
    required this.id,
    required this.campusId,
    required this.name,
    required this.slug,
    this.description,
    this.category,
    this.iconEmoji = '💬',
    this.bannerUrl,
    this.memberCount = 0,
    this.isOfficial = false,
    this.isPrivate = false,
    this.createdBy,
    required this.createdAt,
  });

  factory BoardModel.fromJson(Map<String, dynamic> json) {
    return BoardModel(
      id: json['id'],
      campusId: json['campus_id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      category: json['category'],
      iconEmoji: json['icon_emoji'] ?? '💬',
      bannerUrl: json['banner_url'],
      memberCount: json['member_count'] ?? 0,
      isOfficial: json['is_official'] ?? false,
      isPrivate: json['is_private'] ?? false,
      createdBy: json['created_by'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
