class EventModel {
  final String id;
  final String? organizerId;
  final String? campusId;
  final String? boardId;
  final String title;
  final String? description;
  final String? location;
  final DateTime startsAt;
  final DateTime? endsAt;
  final String? bannerUrl;
  final int? maxCapacity;
  final int rsvpCount;
  final bool isFree;
  final DateTime createdAt;

  EventModel({
    required this.id,
    this.organizerId,
    this.campusId,
    this.boardId,
    required this.title,
    this.description,
    this.location,
    required this.startsAt,
    this.endsAt,
    this.bannerUrl,
    this.maxCapacity,
    this.rsvpCount = 0,
    this.isFree = true,
    required this.createdAt,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'],
      organizerId: json['organizer_id'],
      campusId: json['campus_id'],
      boardId: json['board_id'],
      title: json['title'],
      description: json['description'],
      location: json['location'],
      startsAt: DateTime.parse(json['starts_at']),
      endsAt: json['ends_at'] != null ? DateTime.parse(json['ends_at']) : null,
      bannerUrl: json['banner_url'],
      maxCapacity: json['max_capacity'],
      rsvpCount: json['rsvp_count'] ?? 0,
      isFree: json['is_free'] ?? true,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
