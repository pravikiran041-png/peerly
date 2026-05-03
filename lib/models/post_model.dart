import 'user_model.dart';

class PostModel {
  final String id;
  final String userId;
  final String? text;
  final String? imageUrl;
  final DateTime createdAt;
  final UserModel? user;
  final int commentCount;
  final int likeCount;
  final bool isLikedByMe;

  PostModel({
    required this.id,
    required this.userId,
    this.text,
    this.imageUrl,
    required this.createdAt,
    this.user,
    this.commentCount = 0,
    this.likeCount = 0,
    this.isLikedByMe = false,
  });

  factory PostModel.fromJson(Map<String, dynamic> json, {String? currentUserId}) {
    int parsedCommentCount = 0;
    if (json['comments'] != null && json['comments'] is List) {
      parsedCommentCount = json['comments'].length;
    } else if (json['comments'] != null && json['comments'] is Map) {
      parsedCommentCount = json['comments']['count'] ?? 0;
    }

    int parsedLikeCount = 0;
    bool likedByMe = false;
    
    if (json['post_likes'] != null) {
      if (json['post_likes'] is List) {
        final likes = json['post_likes'] as List;
        parsedLikeCount = likes.length;
        if (currentUserId != null) {
          likedByMe = likes.any((like) => like['user_id'] == currentUserId);
        }
      } else if (json['post_likes'] is Map) {
        parsedLikeCount = json['post_likes']['count'] ?? 0;
      }
    }

    return PostModel(
      id: json['id'],
      userId: json['user_id'],
      text: json['text'],
      imageUrl: json['image_url'],
      createdAt: DateTime.parse(json['created_at']),
      user: json['users'] != null ? UserModel.fromJson(json['users']) : null,
      commentCount: parsedCommentCount,
      likeCount: parsedLikeCount,
      isLikedByMe: likedByMe,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'text': text,
      'image_url': imageUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }

  PostModel copyWith({
    int? commentCount,
    int? likeCount,
    bool? isLikedByMe,
  }) {
    return PostModel(
      id: id,
      userId: userId,
      text: text,
      imageUrl: imageUrl,
      createdAt: createdAt,
      user: user,
      commentCount: commentCount ?? this.commentCount,
      likeCount: likeCount ?? this.likeCount,
      isLikedByMe: isLikedByMe ?? this.isLikedByMe,
    );
  }
}
