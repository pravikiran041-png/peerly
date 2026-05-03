import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/board_model.dart';

class BoardRepository {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<BoardModel>> getBoards(String campusId) async {
    final response = await _client
        .from('boards')
        .select()
        .eq('campus_id', campusId)
        .order('name');
    
    return (response as List).map((b) => BoardModel.fromJson(b)).toList();
  }

  Future<List<BoardModel>> getMyBoards(String userId) async {
    final response = await _client
        .from('board_members')
        .select('boards(*)')
        .eq('user_id', userId);
    
    return (response as List).map((b) => BoardModel.fromJson(b['boards'])).toList();
  }

  Future<void> joinBoard(String userId, String boardId) async {
    await _client.from('board_members').insert({'user_id': userId, 'board_id': boardId});
  }

  Future<void> leaveBoard(String userId, String boardId) async {
    await _client.from('board_members').delete().match({'user_id': userId, 'board_id': boardId});
  }
}
