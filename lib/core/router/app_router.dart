import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../constants/route_constants.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';

/// Go Router configuration.
///
/// Phase 0 wires only Splash → Dashboard. Auth guarding (redirect logic
/// based on login state) is added in Phase 1 by extending [redirect]
/// here — the router shape itself does not change, only the guard
/// function gains real logic once an auth provider exists.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouteConstants.splash,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: RouteConstants.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteConstants.dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      // Phase 1 adds:
      // GoRoute(path: RouteConstants.login, ...),
      // GoRoute(path: RouteConstants.register, ...),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri.path}'),
      ),
    ),
  );
});
