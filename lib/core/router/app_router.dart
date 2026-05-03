import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../features/auth/screens/splash_screen.dart';
import '../../../features/auth/screens/onboarding_screen.dart';
import '../../../features/auth/screens/login_screen.dart';
import '../../../features/auth/screens/profile_setup_screen.dart';
import '../../../features/feed/screens/home_feed_screen.dart';
import '../../../features/feed/screens/create_post_screen.dart';
import '../../../features/auth/providers/auth_provider.dart';

import '../../shared/widgets/main_layout.dart';
import '../../features/boards/screens/boards_list_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/create-post',
      builder: (context, state) => const CreatePostScreen(),
    ),
    GoRoute(
      path: '/profile-setup',
      builder: (context, state) => const ProfileSetupScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainLayout(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeFeedScreen(),
        ),
        GoRoute(
          path: '/community',
          builder: (context, state) => const BoardsListScreen(),
        ),
        GoRoute(
          path: '/events',
          builder: (context, state) => const Scaffold(body: Center(child: Text('Events Coming Soon'))),
        ),
      ],
    ),
  ],
  redirect: (context, state) {
    final container = ProviderScope.containerOf(context);
    final user = container.read(authNotifierProvider).value;
    final profile = container.read(profileProvider);

    final isLoggingIn = state.matchedLocation == '/login';
    final isSplash = state.matchedLocation == '/splash';
    final isOnboarding = state.matchedLocation == '/onboarding';
    final isSetup = state.matchedLocation == '/profile-setup';

    // If we are on splash, let it handle the initial delay
    if (isSplash) return null;

    // Not logged in -> go to onboarding/login
    if (user == null) {
      if (isLoggingIn || isOnboarding) return null;
      return '/onboarding';
    }

    // Logged in but no profile -> go to setup
    if (profile == null || profile.username.isEmpty) {
      if (isSetup) return null;
      return '/profile-setup';
    }

    // Fully logged in and setup -> go to home
    if (isLoggingIn || isOnboarding || isSetup || isSplash) {
      return '/';
    }

    return null;
  },
);
