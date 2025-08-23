import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/cupertino.dart';
import '../features/auth/presentation/pages/login_screen.dart';
import '../features/auth/presentation/pages/signup_screen.dart';
import '../features/auth/presentation/pages/forgot_password_screen.dart';
import '../features/home/presentation/pages/main_screen.dart';
import '../features/home/presentation/pages/settings_screen.dart';

class AppRouteNames {
  static const String main = 'main';
  static const String login = 'login';
  static const String signup = 'signup';
  static const String forgotPassword = 'forgot-password';
  static const String settings = 'settings';
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: AppRouteNames.main,
      path: '/',
      pageBuilder: (context, state) => _adaptivePage(context, const MainScreen(), state),
    ),
    GoRoute(
      name: AppRouteNames.login,
      path: '/login',
  pageBuilder: (context, state) => _adaptivePage(context, const LoginScreen(), state),
    ),
    GoRoute(
      name: AppRouteNames.signup,
      path: '/signup',
  pageBuilder: (context, state) => _adaptivePage(context, const SignupScreen(), state),
    ),
    GoRoute(
      name: AppRouteNames.forgotPassword,
      path: '/forgot-password',
  pageBuilder: (context, state) => _adaptivePage(context, const ForgotPasswordScreen(), state),
    ),
    GoRoute(
      name: AppRouteNames.settings,
      path: '/settings',
  pageBuilder: (context, state) => _adaptivePage(context, const SettingsScreen(), state),
    ),
  ],
  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('Page not found')),
  ),
);

/// Create a platform-adaptive Page
Page<dynamic> _adaptivePage(BuildContext context, Widget child, GoRouterState state) {
  final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

  if (isIOS) {
  return CupertinoPage(key: state.pageKey, child: child);
  }

  return MaterialPage(key: state.pageKey, child: child);
}
