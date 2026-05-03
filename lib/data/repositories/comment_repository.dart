import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/comment_model.dart';

class CommentRepository {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<CommentModel>> getComments(String postId) async {
    final response = await _client
        .from('comments')
        .select('*, profiles(*)')
        .eq('post_id', postId)
        .order('created_at', ascending: true);
    
    return (response as List).map((c) => CommentModel.fromJson(c)).toList();
  }

  Future<void> createComment({
    required String postId,
    required String authorId,
    required String content,
  }) async {
    await _client.from('comments').insert({
      'post_id': postId,
      'author_id': authorId,
      'content': content,
    });
  }
}
