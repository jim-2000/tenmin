import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:tenmin/core/router/app_routes.dart';
import 'package:tenmin/env.dart';
import 'package:tenmin/features/notices/presentation/screens/notices_screen.dart';
import 'package:tenmin/features/settings/presentation/screens/settings_screen.dart';

part 'app_router.g.dart';

// App router: the notice board and the settings page.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => GoRouter(
  initialLocation: AppRoutes.notices,
  debugLogDiagnostics: Env.isDev,
  routes: [
    GoRoute(path: AppRoutes.notices, builder: (_, _) => const NoticesScreen()),
    GoRoute(
      path: AppRoutes.settings,
      builder: (_, _) => const SettingsScreen(),
    ),
  ],
);
