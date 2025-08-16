import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../core/utils/platform_utils.dart';

// Feature imports
import '../features/auth/presentation/pages/login_screen.dart';
import '../features/auth/presentation/pages/signup_screen.dart';
import '../features/auth/presentation/pages/forgot_password_screen.dart';
import '../features/home/presentation/pages/main_screen.dart';
import '../features/home/presentation/pages/settings_screen.dart';

/// App routes configuration with platform-adaptive navigation
class AppRoutes {
  // Route names
  static const String main = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String settings = '/settings';

  /// Generate routes based on route settings
  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case main:
        return _createRoute(const MainScreen());
      
      case login:
        return _createRoute(const LoginScreen());
      
      case signup:
        return _createRoute(const SignupScreen());
      
      case forgotPassword:
        return _createRoute(const ForgotPasswordScreen());
      
      case settings:
        return _createRoute(const SettingsScreen());
      
      default:
        return _createRoute(
          const NotFoundScreen(),
        );
    }
  }

  /// Create platform-adaptive route
  static Route<T> _createRoute<T>(Widget page) {
    if (PlatformUtils.isIOS) {
      return CupertinoPageRoute<T>(builder: (_) => page);
    }

    return MaterialPageRoute<T>(builder: (_) => page);
  }

  /// Get all route names for easy access
  static List<String> get allRoutes => [
    main,
    login,
    signup,
    forgotPassword,
    settings,
  ];
}

/// 404 Not Found screen
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Not Found'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              '404',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Page not found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'The page you are looking for does not exist.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
