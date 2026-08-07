import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/logger.dart';

/// Drives the Application Startup Flow:
/// Splash → Initialize Services (Theme/Isar/Firebase/Notifications/
/// Local Settings/Sync Queue) → Authentication Check → Dashboard/Login.
///
/// Phase 0 only performs the Isar-open step and the minimum splash
/// duration. Phase 1 extends [build] with a real authentication check
/// that decides whether navigation should go to `/dashboard` or
/// `/login` — the state shape (`SplashResult`) already supports that
/// without a breaking change.
enum SplashDestination { dashboard, login }

class SplashResult {
  final SplashDestination destination;
  const SplashResult(this.destination);
}

final splashInitProvider = FutureProvider<SplashResult>((ref) async {
  final stopwatch = Stopwatch()..start();

  try {
    await ref.read(isarInitProvider.future);
    AppLogger.info('Isar database opened successfully.');
  } catch (e, st) {
    AppLogger.error('Failed to open Isar database', error: e, stackTrace: st);
    // Phase 0 intentionally does not block navigation on this failure —
    // Phase 1+ features will surface a proper blocking error screen
    // once real data depends on the database being available.
  }

  // Enforce the minimum splash duration so initialization never flashes.
  final elapsed = stopwatch.elapsed;
  if (elapsed < AppConstants.splashMinDuration) {
    await Future.delayed(AppConstants.splashMinDuration - elapsed);
  }

  // Phase 1 replaces this with a real auth-state check.
  return const SplashResult(SplashDestination.dashboard);
});
