import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/auth_provider.dart';
import '../providers/feed_provider.dart';
import 'create_post_screen.dart';
import 'comments_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<AuthProvider>(context, listen: false).userModel;
      Provider.of<FeedProvider>(context, listen: false).fetchPosts(currentUserId: user?.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = Provider.of<AuthProvider>(context, listen: false).userModel?.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Peerly'),
        leading: const Icon(Icons.school_rounded, color: Color(0xFF6C63FF)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.grey),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).signOut();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Campus...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
              ),
              readOnly: true,
            ).animate().fadeIn().slideY(begin: -0.2),
          ),
          Expanded(
            child: Consumer<FeedProvider>(
              builder: (context, feed, child) {
                if (feed.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (feed.posts.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade300),
                        const SizedBox(height: 16),
                        Text('No posts yet. Be the first!', style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ).animate().fadeIn(),
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => feed.fetchPosts(currentUserId: currentUserId),
                  color: Theme.of(context).primaryColor,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: feed.posts.length,
                    itemBuilder: (context, index) {
                      final post = feed.posts[index];
                      return Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CommentsScreen(post: post),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundImage: post.user?.avatarUrl != null
                                          ? CachedNetworkImageProvider(post.user!.avatarUrl!)
                                          : null,
                                      backgroundColor: Colors.grey.shade200,
                                      child: post.user?.avatarUrl == null
                                          ? const Icon(Icons.person, color: Colors.grey)
                                          : null,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            post.user?.username ?? 'Anonymous',
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                          ),
                                          Text(
                                            timeago.format(post.createdAt),
                                            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.more_horiz, color: Colors.grey),
                                      onPressed: () {},
                                    )
                                  ],
                                ),
                                const SizedBox(height: 12),
                                if (post.text != null && post.text!.isNotEmpty) ...[
                                  Text(post.text!, style: const TextStyle(fontSize: 15)),
                                  const SizedBox(height: 12),
                                ],
                                if (post.imageUrl != null && post.imageUrl!.isNotEmpty) ...[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: CachedNetworkImage(
                                      imageUrl: post.imageUrl!,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => Container(
                                        height: 200,
                                        color: Colors.grey.shade100,
                                        child: const Center(child: CircularProgressIndicator()),
                                      ),
                                      errorWidget: (context, url, error) => const Icon(Icons.error),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                Row(
                                  children: [
                                    // Like Button
                                    InkWell(
                                      borderRadius: BorderRadius.circular(20),
                                      onTap: () {
                                        if (currentUserId != null) {
                                          feed.toggleLike(post.id, currentUserId);
                                        }
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        child: Row(
                                          children: [
                                            Icon(
                                              post.isLikedByMe ? Icons.favorite : Icons.favorite_border, 
                                              color: post.isLikedByMe ? const Color(0xFFFF6584) : Colors.grey.shade600,
                                              size: 22,
                                            ).animate(target: post.isLikedByMe ? 1 : 0).scale(duration: 150.ms),
                                            const SizedBox(width: 6),
                                            Text(
                                              '${post.likeCount}', 
                                              style: TextStyle(
                                                color: post.isLikedByMe ? const Color(0xFFFF6584) : Colors.grey.shade600,
                                                fontWeight: post.isLikedByMe ? FontWeight.bold : FontWeight.normal
                                              )
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    // Comment Button
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      child: Row(
                                        children: [
                                          Icon(Icons.chat_bubble_outline, size: 20, color: Colors.grey.shade600),
                                          const SizedBox(width: 6),
                                          Text('${post.commentCount}', style: TextStyle(color: Colors.grey.shade600)),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ).animate().fadeIn(delay: (50 * index).ms).slideY(begin: 0.1);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreatePostScreen()),
          );
        },
        child: const Icon(Icons.add_rounded, size: 32),
      ).animate().scale(delay: 500.ms, curve: Curves.easeOutBack),
    );
  }
}
