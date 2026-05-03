import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';

class BoardsListScreen extends ConsumerWidget {
  const BoardsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearGroups = [
      {'year': '1st Year', 'desc': 'Freshers Community', 'icon': Icons.looks_one_outlined, 'color': Colors.blue},
      {'year': '2nd Year', 'desc': 'Sophomore Lounge', 'icon': Icons.looks_two_outlined, 'color': Colors.green},
      {'year': '3rd Year', 'desc': 'Junior Forum', 'icon': Icons.looks_3_outlined, 'color': Colors.orange},
      {'year': '4th Year', 'desc': 'Senior Circle', 'icon': Icons.looks_4_outlined, 'color': Colors.purple},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Communities'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.lg),
        children: [
          Text('Year Groups', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
          const SizedBox(height: AppSizes.md),
          ...yearGroups.map((group) => _GroupCard(
            title: group['year'] as String,
            subtitle: group['desc'] as String,
            icon: group['icon'] as IconData,
            color: group['color'] as Color,
            onTap: () {
              // Open Chat Screen
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Joining ${group['year']}...')),
              );
            },
          )),
          const SizedBox(height: AppSizes.xl),
          Text('Topic Boards', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
          const SizedBox(height: AppSizes.md),
          const _GroupCard(
            title: 'Marketplace',
            subtitle: 'Buy & Sell items',
            icon: Icons.shopping_bag_outlined,
            color: Colors.pink,
          ),
          const _GroupCard(
            title: 'Events',
            subtitle: 'Campus happenings',
            icon: Icons.event_outlined,
            color: Colors.indigo,
          ),
        ],
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _GroupCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.border.withOpacity(0.5)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
      ),
    );
  }
}
