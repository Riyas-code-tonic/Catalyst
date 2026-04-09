import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../core/providers/firebase_providers.dart';
import 'route_names.dart';
import 'splash_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: _RouterNotifier(ref),
    redirect: (context, state) {
      final splashDone = ref.read(splashDoneProvider);
      final currentLocation = state.matchedLocation;

      // Always wait for splash animation to finish first
      if (!splashDone) {
        return currentLocation == RouteNames.splash ? null : RouteNames.splash;
      }

      final authState = ref.read(authStateProvider);

      // Auth still loading → stay on splash
      if (authState.isLoading) {
        return currentLocation == RouteNames.splash ? null : RouteNames.splash;
      }

      final firebaseUser = authState.value;
      final isLoggedIn = firebaseUser != null;
      final isOnSplash = currentLocation == RouteNames.splash;
      final isOnLogin = currentLocation == RouteNames.login;

      // Not logged in → go to login
      if (!isLoggedIn) {
        return (isOnLogin || isOnSplash) ? null : RouteNames.login;
      }

      // Logged in → check Firestore profile
      final appUser = ref.read(currentUserProvider).value;

      // Firestore still loading → stay on splash
      if (appUser == null) {
        return isOnSplash ? null : RouteNames.splash;
      }

      // New user → onboarding
      if (!appUser.isOnboarded) {
        return currentLocation == RouteNames.onboarding
            ? null
            : RouteNames.onboarding;
      }

      // Fully onboarded → home
      if (isOnSplash || isOnLogin) return RouteNames.home;

      return null;
    },
    routes: [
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
      GoRoute(
        path: RouteNames.home,
        builder: (_, __) => const HomeScreen(),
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