class NotificationModel {
  final String id;
  final String userId;
  final String type;
  final String? actorId;
  final String? targetId;
  final String? targetType;
  final String? message;
  final bool isRead;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    this.actorId,
    this.targetId,
    this.targetType,
    this.message,
    this.isRead = false,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      userId: json['user_id'],
      type: json['type'],
      actorId: json['actor_id'],
      targetId: json['target_id'],
      targetType: json['target_type'],
      message: json['message'],
      isRead: json['is_read'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
