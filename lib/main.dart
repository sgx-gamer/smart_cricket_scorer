import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/config/firebase_options.dart';
import 'core/constants/app_constants.dart';
import 'core/di/theme_providers.dart';
import 'core/enums/app_theme_mode.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase init is wrapped defensively: `firebase_options.dart` is a
  // placeholder until `flutterfire configure` is run against a real
  // project (see that file's header comment). The app must still boot
  // to the splash/dashboard shell in the meantime so Phase 0 folder
  // structure and UI can be reviewed before Firebase credentials exist.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    AppLogger.info('Firebase initialized.');
  } catch (e, st) {
    AppLogger.error(
      'Firebase initialization skipped/failed — run `flutterfire configure` '
      'before relying on any cloud feature.',
      error: e,
      stackTrace: st,
    );
  }

  runApp(const ProviderScope(child: SmartCricketScorerApp()));
}

class SmartCricketScorerApp extends ConsumerWidget {
  const SmartCricketScorerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _mapThemeMode(themeMode),
      routerConfig: router,
    );
  }

  ThemeMode _mapThemeMode(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }
}
