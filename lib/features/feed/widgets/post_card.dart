import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:flutter_animate/flutter_animate.dart';
import '../../../data/models/post_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';
import 'comment_sheet.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onTap;

  const PostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border.withOpacity(0.5))),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: AppColors.border,
                  backgroundImage: !post.isAnonymous && post.author?.avatarUrl != null
                      ? CachedNetworkImageProvider(post.author!.avatarUrl!)
                      : null,
                  child: post.isAnonymous || post.author?.avatarUrl == null
                      ? Icon(post.isAnonymous ? Icons.face_retouching_natural : Icons.person, size: 12, color: AppColors.textMuted)
                      : null,
                ),
                const SizedBox(width: 8),
                Text(
                  post.isAnonymous ? 'Anonymous' : (post.author?.username ?? 'user'),
                  style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary),
                ),
                const SizedBox(width: 6),
                Text('•', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
                const SizedBox(width: 6),
                Text(
                  timeago.format(post.createdAt, locale: 'en_short'),
                  style: AppTextStyles.caption.copyWith(fontSize: 11),
                ),
                const Spacer(),
                if (post.board != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      post.board!.name,
                      style: AppTextStyles.label.copyWith(color: AppColors.primary, fontSize: 9),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (post.title != null && post.title!.isNotEmpty && post.title!.toLowerCase() != 'untitled')
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  post.title!,
                  style: AppTextStyles.heading3.copyWith(fontSize: 16, height: 1.2, color: AppColors.textPrimary),
                ),
              ),
            Text(
              post.content ?? '',
              style: AppTextStyles.bodyMedium.copyWith(fontSize: 14, color: AppColors.textPrimary, height: 1.4),
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
            ),
            if (post.imageUrls.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: post.imageUrls.first,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 180,
                  ),
                ),
              ),
            if (post.pollData != null) _buildPoll(context),
            const SizedBox(height: 12),
            Row(
              children: [
                _VoteButton(
                  isLiked: post.isLikedByMe,
                  count: post.likeCount,
                  onTap: onLike,
                ),
                const SizedBox(width: 16),
                _ActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: post.commentCount.toString(),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => CommentSheet(postId: post.id),
                    );
                  },
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.share_outlined, size: 18),
                  onPressed: () {},
                  visualDensity: VisualDensity.compact,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildPoll(BuildContext context) {
    final poll = post.pollData!;
    final options = List<Map<String, dynamic>>.from(poll['options'] ?? []);
    final totalVotes = options.fold<int>(0, (sum, opt) => sum + (opt['votes'] as int? ?? 0));

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...options.map((opt) {
            final votes = opt['votes'] as int? ?? 0;
            final percent = totalVotes == 0 ? 0.0 : votes / totalVotes;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Stack(
                children: [
                  Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.border.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: percent,
                    child: Container(
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          Text(opt['text'] ?? '', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                          const Spacer(),
                          Text('${(percent * 100).toInt()}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          Text('$totalVotes votes', style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

class _VoteButton extends StatelessWidget {
  final bool isLiked;
  final int count;
  final VoidCallback onTap;

  const _VoteButton({required this.isLiked, required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.border.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(
              isLiked ? Icons.arrow_circle_up_rounded : Icons.arrow_circle_up_outlined,
              color: isLiked ? AppColors.primary : AppColors.textSecondary,
              size: 22,
            ),
            onPressed: onTap,
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(4),
          ),
          Text(
            count.toString(),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: isLiked ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_circle_down_outlined, size: 22),
            onPressed: () {},
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(4),
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(
              label, 
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary, 
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
