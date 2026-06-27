class RouteNames {
  RouteNames._();

  // Auth / setup
  static const splash      = '/';
  static const login       = '/login';
  static const onboarding  = '/onboarding';

  // Main tabs (inside shell)
  static const home        = '/home';
  static const community   = '/community';
  static const arena       = '/arena';
  static const profile     = '/profile';

  // Nested routes
  static const teamDetail  = '/community/team/:teamId';
  static const hackathonDetail = '/arena/hackathon/:hackathonId';
  static const notifications = '/notifications';
  static const admin       = '/admin';

  // Follow system
  static const userProfile    = '/user/:userId';
  static const followRequests = '/follow-requests';
  static const followers      = '/followers/:uid';
  static const following      = '/following/:uid';
}