import 'package:event_app/core/constants/app_routes.dart';
import 'package:event_app/features/auth/splash_screen.dart';
import 'package:event_app/features/events/event_detail_screen.dart';
import 'package:event_app/features/home/home_screen.dart';
import 'package:event_app/features/organizer/applications_screen.dart';
import 'package:event_app/features/organizer/edit_event_screen.dart';
import 'package:event_app/features/organizer/organizer_dashboard_screen.dart';
import 'package:event_app/features/profile/profile_screen.dart';
import 'package:event_app/features/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const HomeScreen(),
        transitionsBuilder: _fadeSlideTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.eventDetail,
      name: 'eventDetail',
      pageBuilder: (context, state) {
        final eventId = state.pathParameters['id']!;
        return CustomTransitionPage(
          key: state.pageKey,
          child: EventDetailScreen(eventId: eventId),
          transitionsBuilder: _slideUpTransition,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.search,
      name: 'search',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SearchScreen(),
        transitionsBuilder: _fadeSlideTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.profile,
      name: 'profile',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const ProfileScreen(),
        transitionsBuilder: _fadeSlideTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.organizerDashboard,
      name: 'organizerDashboard',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const OrganizerDashboardScreen(),
        transitionsBuilder: _fadeSlideTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.editEvent,
      name: 'editEvent',
      pageBuilder: (context, state) {
        final eventId = state.pathParameters['id']!;
        return CustomTransitionPage(
          key: state.pageKey,
          child: EditEventScreen(eventId: eventId),
          transitionsBuilder: _slideUpTransition,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.applications,
      name: 'applications',
      pageBuilder: (context, state) {
        final eventId = state.pathParameters['id']!;
        return CustomTransitionPage(
          key: state.pageKey,
          child: ApplicationsScreen(eventId: eventId),
          transitionsBuilder: _slideUpTransition,
        );
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline_rounded,
              size: 60, color: Color(0xFFFF7675)),
          const SizedBox(height: 16),
          Text(
            'Page not found',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: const Text('Go Home'),
          ),
        ],
      ),
    ),
  ),
);

Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)
    get _fadeSlideTransition =>
        (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.04, 0),
              end: Offset.zero,
            ).animate(curved),
            child: FadeTransition(opacity: curved, child: child),
          );
        };

Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)
    get _slideUpTransition => (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.06),
              end: Offset.zero,
            ).animate(curved),
            child: FadeTransition(opacity: curved, child: child),
          );
        };
