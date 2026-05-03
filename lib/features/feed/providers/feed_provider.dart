import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/post_model.dart';
import '../../../data/repositories/post_repository.dart';
import '../../auth/providers/auth_provider.dart';

final postRepositoryProvider = Provider((ref) => PostRepository());

class FeedNotifier extends StateNotifier<AsyncValue<List<PostModel>>> {
  final PostRepository _repository;
  final Ref _ref;
  int _offset = 0;
  final int _limit = 20;

  FeedNotifier(this._repository, this._ref) : super(const AsyncValue.loading());

  Future<void> fetchFeed({bool refresh = false}) async {
    if (refresh) {
      _offset = 0;
      state = const AsyncValue.loading();
    }

    final profile = _ref.read(profileProvider);
    
    try {
      final posts = await _repository.getFeed(
        campusId: profile?.campusId ?? 'all',
        currentUserId: profile?.id,
        limit: _limit,
        offset: _offset,
      );

      if (refresh) {
        state = AsyncValue.data(posts);
      } else {
        state = AsyncValue.data([...state.value ?? [], ...posts]);
      }
      _offset += posts.length;
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> toggleLike(String postId) async {
    final posts = state.value;
    if (posts == null) return;

    final index = posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final post = posts[index];
    final isLiked = post.isLikedByMe;
    final userId = _ref.read(profileProvider)?.id;
    if (userId == null) return;

    // Optimistic update
    final updatedPost = post.copyWith(
      isLikedByMe: !isLiked,
      likeCount: post.likeCount + (isLiked ? -1 : 1),
    );
    
    state = AsyncValue.data([
      ...posts.sublist(0, index),
      updatedPost,
      ...posts.sublist(index + 1),
    ]);

    try {
      await _repository.toggleLike(postId, userId, isLiked);
    } catch (e) {
      // Revert on error
      state = AsyncValue.data(posts);
    }
  }
}

final feedProvider = StateNotifierProvider<FeedNotifier, AsyncValue<List<PostModel>>>((ref) {
  return FeedNotifier(ref.watch(postRepositoryProvider), ref);
});
