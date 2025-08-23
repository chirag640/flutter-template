import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:provider/provider.dart';

// Core imports
import 'core/providers/theme_provider.dart';
import 'core/services/logger_service.dart';
import 'core/services/api_service.dart';
import 'core/services/error_reporting.dart';
import 'core/theme/app_theme.dart';

// Demo screen
import 'screens/adaptive_widgets_demo.dart';
import 'routes/go_app_routes.dart';
// Localization removed - using hard-coded English strings

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize services (including optional error reporting)
  await _initializeServices();
  
  // Set system UI overlay style
  await _setSystemUIOverlayStyle();
  
  log.i("🚀 Application Started Successfully");
  
  runApp(const MyApp());
}

/// Initialize all core services
Future<void> _initializeServices() async {
  try {
    // Initialize logger
    log.initialize();
    log.i("📝 Logger service initialized");
    
    // Initialize API service
    ApiService().initialize();
    log.i("🌐 API service initialized");
    
    // Initialize error reporting (Sentry) in a guarded runner
    await ErrorReporting.initialize(appRunner: () async {
      // nothing special here; app runner will continue to run after initialization
    });
    log.i("📡 Error reporting initialized (if enabled)");
    
  } catch (e, stackTrace) {
    log.e("❌ Failed to initialize services", e, stackTrace);
  }
}

/// Set system UI overlay style for status bar and navigation bar
Future<void> _setSystemUIOverlayStyle() async {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MultiProvider(
          providers: [
            // Theme Provider
            ChangeNotifierProvider(
              create: (context) => ThemeProvider(),
            ),
            // Add more providers here as needed
          ],
          child: Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              // Wait for theme to initialize
              if (!themeProvider.isInitialized) {
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  home: const SplashScreen(),
                );
              }
              return DynamicColorBuilder(
                builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
                  final light = AppTheme.lightThemeFrom(colorScheme: lightDynamic);
                  final dark = AppTheme.darkThemeFrom(colorScheme: darkDynamic);

                  return MaterialApp.router(
                    debugShowCheckedModeBanner: false,
                    title: 'Flutter Setup Template',

                    // Theme configuration (supports dynamic color on Android 12+)
                    theme: light,
                    darkTheme: dark,
                    themeMode: themeProvider.themeMode,

                    // Navigation configuration (GoRouter)
                    routerConfig: appRouter,
                    // initialRoute: AppRoutes.main,
                    // onGenerateRoute: AppRoutes.generateRoute,

                    // Global app configuration
                    builder: (context, child) {
                      return MediaQuery(
                        data: MediaQuery.of(context).copyWith(
                          textScaler: TextScaler.linear(1.0), // Prevent text scaling issues
                        ),
                        child: child!,
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

/// Simple splash screen while initializing
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF4A5568),
                Color(0xFF2D3748),
              ],
            ),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                SizedBox(height: 24),
                Text(
                  'Flutter Setup Template',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Initializing...',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
