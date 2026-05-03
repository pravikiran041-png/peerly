import 'profile_model.dart';

class CommentModel {
  final String id;
  final String postId;
  final String? authorId;
  final String? parentId;
  final String content;
  final bool isAnonymous;
  final int likeCount;
  final DateTime createdAt;
  final ProfileModel? author;

  CommentModel({
    required this.id,
    required this.postId,
    this.authorId,
    this.parentId,
    required this.content,
    this.isAnonymous = false,
    this.likeCount = 0,
    required this.createdAt,
    this.author,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      postId: json['post_id'],
      authorId: json['author_id'],
      parentId: json['parent_id'],
      content: json['content'],
      isAnonymous: json['is_anonymous'] ?? false,
      likeCount: json['like_count'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
      author: json['profiles'] != null ? ProfileModel.fromJson(json['profiles']) : null,
    );
  }
}
