import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/post_model.dart';
import '../models/comment_model.dart';
import 'supabase_service.dart';

class DatabaseService {
  final SupabaseClient _client = SupabaseService.client;

  Future<List<PostModel>> getPosts({String? currentUserId}) async {
    final response = await _client
        .from('posts')
        .select('*, users(*), comments(count), post_likes(user_id)')
        .order('created_at', ascending: false);
    
    return (response as List).map((post) => PostModel.fromJson(post, currentUserId: currentUserId)).toList();
  }

  Future<PostModel> createPost({required String userId, String? text, String? imageUrl}) async {
    final response = await _client.from('posts').insert({
      'user_id': userId,
      'text': text,
      'image_url': imageUrl,
    }).select('*, users(*)').single();

    return PostModel.fromJson(response, currentUserId: userId);
  }

  Future<void> toggleLike(String postId, String userId, bool isCurrentlyLiked) async {
    if (isCurrentlyLiked) {
      await _client.from('post_likes').delete().match({'post_id': postId, 'user_id': userId});
    } else {
      await _client.from('post_likes').insert({'post_id': postId, 'user_id': userId});
    }
  }

  Future<List<CommentModel>> getComments(String postId) async {
    final response = await _client
        .from('comments')
        .select('*, users(*)')
        .eq('post_id', postId)
        .order('created_at', ascending: true);
    
    return (response as List).map((comment) => CommentModel.fromJson(comment)).toList();
  }

  Future<CommentModel> createComment({required String postId, required String userId, required String text}) async {
    final response = await _client.from('comments').insert({
      'post_id': postId,
      'user_id': userId,
      'text': text,
    }).select('*, users(*)').single();

    return CommentModel.fromJson(response);
  }
}
