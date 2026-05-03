import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/database_service.dart';

class FeedProvider extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  
  List<PostModel> _posts = [];
  bool _isLoading = true;

  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;

  Future<void> fetchPosts({String? currentUserId}) async {
    _isLoading = true;
    notifyListeners();

    try {
      _posts = await _dbService.getPosts(currentUserId: currentUserId);
    } catch (e) {
      print('Error fetching posts: $e');
    }
    
    _isLoading = false;
    notifyListeners();
  }

  void addPost(PostModel post) {
    _posts.insert(0, post);
    notifyListeners();
  }

  Future<void> toggleLike(String postId, String userId) async {
    final postIndex = _posts.indexWhere((p) => p.id == postId);
    if (postIndex == -1) return;

    final post = _posts[postIndex];
    final isLiked = post.isLikedByMe;
    
    // Optimistic update
    _posts[postIndex] = post.copyWith(
      isLikedByMe: !isLiked,
      likeCount: post.likeCount + (isLiked ? -1 : 1),
    );
    notifyListeners();

    try {
      await _dbService.toggleLike(postId, userId, isLiked);
    } catch (e) {
      // Revert if fails
      _posts[postIndex] = post;
      notifyListeners();
    }
  }
}
