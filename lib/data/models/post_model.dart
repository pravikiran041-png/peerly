import 'profile_model.dart';
import 'board_model.dart';

class PostModel {
  final String id;
  final String? authorId;
  final String? campusId;
  final String? boardId;
  final String? title;
  final String? content;
  final List<String> imageUrls;
  final String postType;
  final bool isAnonymous;
  final bool isPinned;
  final int likeCount;
  final int commentCount;
  final int viewCount;
  final String? flair;
  final Map<String, dynamic>? pollData;
  final Map<String, dynamic>? eventData;
  final DateTime createdAt;
  final ProfileModel? author;
  final BoardModel? board;
  final bool isLikedByMe;

  PostModel({
    required this.id,
    this.authorId,
    this.campusId,
    this.boardId,
    this.title,
    this.content,
    this.imageUrls = const [],
    this.postType = 'text',
    this.isAnonymous = false,
    this.isPinned = false,
    this.likeCount = 0,
    this.commentCount = 0,
    this.viewCount = 0,
    this.flair,
    this.pollData,
    this.eventData,
    required this.createdAt,
    this.author,
    this.board,
    this.isLikedByMe = false,
  });

  factory PostModel.fromJson(Map<String, dynamic> json, {String? currentUserId}) {
    bool likedByMe = false;
    if (json['likes'] != null && currentUserId != null) {
      if (json['likes'] is List) {
        likedByMe = (json['likes'] as List).any((l) => l['user_id'] == currentUserId);
      }
    }

    return PostModel(
      id: json['id'],
      authorId: json['author_id'],
      campusId: json['campus_id'],
      boardId: json['board_id'],
      title: json['title'],
      content: json['content'],
      imageUrls: List<String>.from(json['image_urls'] ?? []),
      postType: json['post_type'] ?? 'text',
      isAnonymous: json['is_anonymous'] ?? false,
      isPinned: json['is_pinned'] ?? false,
      likeCount: json['like_count'] ?? 0,
      commentCount: json['comment_count'] ?? 0,
      viewCount: json['view_count'] ?? 0,
      flair: json['flair'],
      pollData: json['poll_data'],
      eventData: json['event_data'],
      createdAt: DateTime.parse(json['created_at']),
      author: json['profiles'] != null ? ProfileModel.fromJson(json['profiles']) : null,
      board: json['boards'] != null ? BoardModel.fromJson(json['boards']) : null,
      isLikedByMe: likedByMe,
    );
  }
}

extension PostCopyWith on PostModel {
  PostModel copyWith({
    bool? isLikedByMe,
    int? likeCount,
    Map<String, dynamic>? pollData,
  }) {
    return PostModel(
      id: id,
      authorId: authorId,
      campusId: campusId,
      boardId: boardId,
      title: title,
      content: content,
      imageUrls: imageUrls,
      postType: postType,
      isAnonymous: isAnonymous,
      isPinned: isPinned,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount,
      viewCount: viewCount,
      flair: flair,
      pollData: pollData ?? this.pollData,
      eventData: eventData,
      createdAt: createdAt,
      author: author,
      board: board,
      isLikedByMe: isLikedByMe ?? this.isLikedByMe,
    );
  }
}
