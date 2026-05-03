import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/auth_provider.dart';
import '../../../core/constants/app_colors.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    // Artificial delay for branding
    await Future.delayed(const Duration(milliseconds: 2000));
    
    if (!mounted) return;

    final user = ref.read(authNotifierProvider).value;
    final profile = ref.read(profileProvider);

    if (user == null) {
      context.go('/onboarding');
    } else {
      if (profile == null) {
        // Double check profile in case it's still loading
        final repo = ref.read(authRepositoryProvider);
        final freshProfile = await repo.getProfile(user.id);
        
        if (mounted) {
          if (freshProfile == null || freshProfile.username.isEmpty) {
            context.go('/profile-setup');
          } else {
            context.go('/');
          }
        }
      } else if (profile.username.isEmpty) {
        context.go('/profile-setup');
      } else {
        context.go('/');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school_rounded, size: 100, color: Colors.white)
                .animate()
                .scale(duration: 800.ms, curve: Curves.easeOutBack)
                .then()
                .shimmer(duration: 1000.ms),
            const SizedBox(height: 24),
            const Text(
              'PEERLY',
              style: TextStyle(
                fontSize: 32, 
                fontWeight: FontWeight.bold, 
                letterSpacing: 8, 
                color: Colors.white,
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}
