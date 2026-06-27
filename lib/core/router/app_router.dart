import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/community/presentation/screens/community_screen.dart';
import '../../features/community/presentation/screens/team_dashboard_screen.dart';
import '../../features/arena/presentation/screens/arena_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/community/presentation/screens/global_chat_screen.dart';
import '../../features/follow/presentation/screens/follow_requests_screen.dart';
import '../../features/follow/presentation/screens/followers_following_screen.dart';
import '../../core/providers/firebase_providers.dart';
import '../widgets/app_shell.dart';
import 'route_names.dart';
import 'splash_provider.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RouteNames.splash,
    refreshListenable: _RouterNotifier(ref),
    redirect: (context, state) {
      final splashDone = ref.read(splashDoneProvider);
      final currentLocation = state.matchedLocation;

      // Hold on splash until animation finishes
      if (!splashDone) {
        return currentLocation == RouteNames.splash
            ? null
            : RouteNames.splash;
      }

      final authState = ref.read(authStateProvider);

      // Auth stream still loading
      if (authState.isLoading) {
        return currentLocation == RouteNames.splash
            ? null
            : RouteNames.splash;
      }

      final firebaseUser = authState.value;
      final isLoggedIn = firebaseUser != null;
      final isOnLogin = currentLocation == RouteNames.login;

      // Not logged in → go to login
      if (!isLoggedIn) {
        return isOnLogin ? null : RouteNames.login;
      }

      // Logged in → check Firestore profile
      final currentUserAsync = ref.read(currentUserProvider);

      // Firestore still loading
      if (currentUserAsync.isLoading) {
        // Stay wherever you are, don't redirect — avoid loop
        return null;
      }

      final appUser = currentUserAsync.value;

      // User doc doesn't exist yet (just signed up) or error
      if (appUser == null) {
        return currentLocation == RouteNames.onboarding
            ? null
            : RouteNames.onboarding;
      }

      // New user → onboarding
      if (!appUser.isOnboarded) {
        return currentLocation == RouteNames.onboarding
            ? null
            : RouteNames.onboarding;
      }

      // Fully onboarded → don't sit on splash or login or onboarding
      if (currentLocation == RouteNames.splash ||
          isOnLogin ||
          currentLocation == RouteNames.onboarding) {
        return RouteNames.home;
      }

      return null;
    },
    routes: [
      // === Pre-auth routes ===
      GoRoute(
        path: RouteNames.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),

      // === Main app shell with tabs ===
      StatefulShellRoute.indexedStack(
        builder: (_, __, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.home,
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.community,
                builder: (_, __) => const CommunityScreen(),
                routes: [
                  GoRoute(
                    path: 'team/:teamId',
                    builder: (_, state) => TeamDashboardScreen(
                      teamId: state.pathParameters['teamId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'room/:roomId',
                    builder: (_, state) => GlobalChatScreen(
                      roomId: state.pathParameters['roomId']!,
                      roomName: state.uri.queryParameters['name'],
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.arena,
                builder: (_, __) => const ArenaScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.profile,
                builder: (_, __) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Global nested routes outside bottom nav bar
      GoRoute(
        path: RouteNames.notifications,
        builder: (_, __) => const NotificationsScreen(),
      ),
      GoRoute(
        path: RouteNames.admin,
        builder: (_, __) => const AdminDashboardScreen(),
      ),
      // ── Follow System Routes ──
      GoRoute(
        path: RouteNames.userProfile,
        builder: (_, state) => ProfileScreen(
          userId: state.pathParameters['userId'],
        ),
      ),
      GoRoute(
        path: RouteNames.followRequests,
        builder: (_, __) => const FollowRequestsScreen(),
      ),
      GoRoute(
        path: RouteNames.followers,
        builder: (_, state) => FollowersFollowingScreen(
          ownerUid: state.pathParameters['uid']!,
          ownerName: state.uri.queryParameters['name'] ?? 'User',
          showFollowers: true,
        ),
      ),
      GoRoute(
        path: RouteNames.following,
        builder: (_, state) => FollowersFollowingScreen(
          ownerUid: state.pathParameters['uid']!,
          ownerName: state.uri.queryParameters['name'] ?? 'User',
          showFollowers: false,
        ),
      ),
    ],
  );
});

class _RouterNotifier extends ChangeNotifier {
  _RouterNotifier(this._ref) {
    _ref.listen(authStateProvider, (_, __) => notifyListeners());
    _ref.listen(currentUserProvider, (_, __) => notifyListeners());
    _ref.listen(splashDoneProvider, (_, __) => notifyListeners());
  }
  final Ref _ref;
}