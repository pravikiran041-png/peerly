import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/post_model.dart';

class PostRepository {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<PostModel>> getFeed({
    required String campusId,
    String? currentUserId,
    int limit = 20,
    int offset = 0,
  }) async {
    var query = _client
        .from('posts')
        .select('*, profiles(*), boards(*), likes(user_id)');
        
    if (campusId != 'all') {
      query = query.eq('campus_id', campusId);
    }

    final response = await query
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);
    
    return (response as List).map((p) => PostModel.fromJson(p, currentUserId: currentUserId)).toList();
  }

  Future<List<PostModel>> getBoardPosts({
    required String boardId,
    String? currentUserId,
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _client
        .from('posts')
        .select('*, profiles(*), boards(*), likes(user_id)')
        .eq('board_id', boardId)
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);
    
    return (response as List).map((p) => PostModel.fromJson(p, currentUserId: currentUserId)).toList();
  }

  Future<void> toggleLike(String postId, String userId, bool isLiked) async {
    if (isLiked) {
      await _client.from('likes').delete().match({
        'user_id': userId,
        'post_id': postId,
      });
    } else {
      await _client.from('likes').insert({
        'user_id': userId,
        'post_id': postId,
      });
    }
  }

  Future<PostModel> createPost({
    required String authorId,
    required String campusId,
    String? boardId,
    String? title,
    String? content,
    List<String> imageUrls = const [],
    Map<String, dynamic>? pollData,
    bool isAnonymous = false,
  }) async {
    // If no board is provided, we use a default global board or just omit it
    final data = {
      'author_id': authorId,
      'campus_id': campusId == 'all' ? null : campusId,
      'title': title ?? 'Untitled',
      'content': content,
      'image_urls': imageUrls,
      'is_anonymous': isAnonymous,
      'poll_data': pollData,
    };

    if (boardId != null) {
      data['board_id'] = boardId;
    }

    final response = await _client.from('posts').insert(data).select('*, profiles(*), boards(*)').maybeSingle();

    if (response == null) throw 'Failed to create post';
    return PostModel.fromJson(response, currentUserId: authorId);
  }
}
