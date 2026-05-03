import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/board_model.dart';
import '../../../data/repositories/board_repository.dart';
import '../../auth/providers/auth_provider.dart';

final boardRepositoryProvider = Provider((ref) => BoardRepository());

final campusBoardsProvider = FutureProvider<List<BoardModel>>((ref) async {
  final profile = ref.watch(profileProvider);
  if (profile == null || profile.campusId == null) return [];
  return ref.read(boardRepositoryProvider).getBoards(profile.campusId!);
});

final myBoardsProvider = FutureProvider<List<BoardModel>>((ref) async {
  final profile = ref.watch(profileProvider);
  if (profile == null) return [];
  return ref.read(boardRepositoryProvider).getMyBoards(profile.id);
});
