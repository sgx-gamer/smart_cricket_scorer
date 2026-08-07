/// Centralized route path + name constants for Go Router.
///
/// Only Phase 0 routes (splash, dashboard shell) are wired to real
/// screens today. Every future phase appends its own route constants
/// here and registers them in `core/router/app_router.dart` — this
/// file is never rewritten wholesale, only extended.
class RouteConstants {
  RouteConstants._();

  // Phase 0
  static const String splash = '/';
  static const String dashboard = '/dashboard';

  // Reserved for Phase 1 (Authentication) — declared now so Phase 0
  // routing logic can reference them without a future breaking change.
  static const String login = '/login';
  static const String register = '/register';
}
