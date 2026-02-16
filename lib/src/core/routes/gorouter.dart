import 'package:security_hrms/src/core/common/widgets/web_view_widget.dart';
import 'package:security_hrms/src/modules/auth/presentation/screens/login_screen.dart';
import 'package:security_hrms/src/modules/auth/presentation/screens/logout_screen.dart';
import 'package:security_hrms/src/modules/auth/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:security_hrms/src/core/constants/app_routes.dart';
import 'package:security_hrms/src/locator.dart';
import 'package:security_hrms/src/modules/auth/presentation/cubits/login_status_cubit.dart';
import 'package:security_hrms/src/modules/dashboard/presentation/screens/dashboard_screen.dart';

/// ============================================================================
/// 💫 Page Transition Animation Wrapper
/// ============================================================================
CustomTransitionPage<T> buildPageWithTransition<T>(Widget child) {
  return CustomTransitionPage<T>(
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeInOut));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
    child: child,
  );
}

/// ============================================================================
/// 🚀 TLB Events Navigation Routes Configuration (GoRouter)
/// ============================================================================
final router = GoRouter(
  navigatorKey: locator<GlobalKey<NavigatorState>>(),
  initialLocation: AppRoutes.SPLASH_SCREEN_ROUTE_PATH,
  redirect: (context, state) async {
    final loginStatus = context.read<LoginStatusCubit>().state;
    return null;
  },
  routes: [
    /// ------------------------------------------------------------------------
    /// ⚡ Splash & Auth
    /// ------------------------------------------------------------------------
    GoRoute(
      name: AppRoutes.SPLASH_SCREEN_ROUTE_NAME,
      path: AppRoutes.SPLASH_SCREEN_ROUTE_PATH,
      pageBuilder: (_, __) => buildPageWithTransition(SplashScreen()),
    ),
    GoRoute(
      name: AppRoutes.LOGIN_SCREEN_ROUTE_NAME,
      path: AppRoutes.LOGIN_SCREEN_ROUTE_PATH,
      pageBuilder: (_, __) => buildPageWithTransition(LoginScreen()),
    ),
    GoRoute(
      name: AppRoutes.LOGOUT_SCREEN_ROUTE_NAME,
      path: AppRoutes.LOGOUT_SCREEN_ROUTE_PATH,
      pageBuilder: (_, __) => buildPageWithTransition(LogoutScreen()),
    ),

    /// ------------------------------------------------------------------------
    /// ⚡ Dashboard
    /// ------------------------------------------------------------------------
    GoRoute(
      name: AppRoutes.DASHBOARD_SCREEN_ROUTE_NAME,
      path: AppRoutes.DASHBOARD_SCREEN_ROUTE_PATH,
      pageBuilder: (_, __) => buildPageWithTransition(DashboardScreen()),
    ),

    /// ------------------------------------------------------------------------
    /// WebView
    /// ------------------------------------------------------------------------
    GoRoute(
      name: AppRoutes.WEB_VIEW_SCREEN_ROUTE_NAME,
      path: AppRoutes.WEB_VIEW_SCREEN_ROUTE_PATH,
      pageBuilder: (_, state) => buildPageWithTransition(
        WebViewScreen(
          title: state.uri.queryParameters['title'] ?? '',
          url: state.uri.queryParameters['url'] ?? '',
        ),
      ),
    ),
  ],
);
