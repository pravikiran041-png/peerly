class ListingModel {
  final String id;
  final String? sellerId;
  final String? campusId;
  final String title;
  final String? description;
  final double? price;
  final String? category;
  final List<String> imageUrls;
  final String? condition;
  final bool isSold;
  final bool isFree;
  final DateTime createdAt;

  ListingModel({
    required this.id,
    this.sellerId,
    this.campusId,
    required this.title,
    this.description,
    this.price,
    this.category,
    this.imageUrls = const [],
    this.condition,
    this.isSold = false,
    this.isFree = false,
    required this.createdAt,
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) {
    return ListingModel(
      id: json['id'],
      sellerId: json['seller_id'],
      campusId: json['campus_id'],
      title: json['title'],
      description: json['description'],
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      category: json['category'],
      imageUrls: List<String>.from(json['image_urls'] ?? []),
      condition: json['condition'],
      isSold: json['is_sold'] ?? false,
      isFree: json['is_free'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
