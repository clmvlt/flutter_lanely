import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanely/features/account/presentation/screens/account_screen.dart';
import 'package:lanely/features/account/presentation/screens/change_password_screen.dart';
import 'package:lanely/features/account/presentation/screens/sessions_screen.dart';
import 'package:lanely/features/auth/presentation/auth_controller.dart';
import 'package:lanely/features/auth/presentation/screens/login_screen.dart';
import 'package:lanely/features/delivery/domain/delivery_phase.dart';
import 'package:lanely/features/delivery/presentation/screens/delivery_flow_screen.dart';
import 'package:lanely/features/delivery/presentation/screens/report_anomaly_screen.dart';
import 'package:lanely/features/settings/presentation/screens/language_screen.dart';
import 'package:lanely/features/settings/presentation/screens/settings_screen.dart';
import 'package:lanely/features/home/presentation/screens/home_screen.dart';
import 'package:lanely/features/shell/presentation/app_shell.dart';
import 'package:lanely/features/splash/presentation/screens/splash_screen.dart';
import 'package:lanely/features/tours/presentation/screens/tour_detail_screen.dart';
import 'package:lanely/features/tours/presentation/tours_providers.dart';
import 'package:lanely/features/transport/presentation/screens/status_history_screen.dart';
import 'package:lanely/features/waybills/presentation/screens/waybill_detail_screen.dart';
import 'package:lanely/features/waybills/presentation/screens/waybills_list_screen.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String waybills = '/waybills';
  static const String account = '/account';
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authControllerProvider, (_, __) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final status = ref.read(authControllerProvider).status;
      final location = state.matchedLocation;

      if (status == AuthStatus.unknown) {
        return location == AppRoutes.splash ? null : AppRoutes.splash;
      }

      final isAuthenticated = status == AuthStatus.authenticated;
      if (!isAuthenticated) {
        return location == AppRoutes.login ? null : AppRoutes.login;
      }

      if (location == AppRoutes.splash || location == AppRoutes.login) {
        return AppRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.waybills,
                builder: (context, state) => const WaybillsListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                builder: (context, state) => const AccountScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/tours/:id',
        builder: (context, state) =>
            TourDetailScreen(tourId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/tours/:id/history',
        builder: (context, state) => StatusHistoryScreen(
          provider: tourHistoryProvider(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/waybills/:id',
        builder: (context, state) =>
            WaybillDetailScreen(waybillId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/waybills/:id/history',
        builder: (context, state) => StatusHistoryScreen(
          provider: waybillHistoryProvider(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/waybills/:id/process/:phase',
        builder: (context, state) => DeliveryFlowScreen(
          waybillId: state.pathParameters['id']!,
          phase: DeliveryPhase.fromWire(state.pathParameters['phase']!),
        ),
      ),
      GoRoute(
        path: '/waybills/:id/report',
        builder: (context, state) =>
            ReportAnomalyScreen(waybillId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/account/password',
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: '/account/sessions',
        builder: (context, state) => const SessionsScreen(),
      ),
      GoRoute(
        path: '/account/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/account/language',
        builder: (context, state) => const LanguageScreen(),
      ),
    ],
  );
});
