import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Error reporting service wrapper.
/// - Initializes Sentry when enabled.
/// - Provides an opt-out stored in SharedPreferences under key 'error_reporting_enabled'.
class ErrorReporting {
  ErrorReporting._();

  static const _prefsKey = 'error_reporting_enabled';

  /// Initialize Sentry conditionally based on persisted setting.
  static Future<void> initialize({required Future<void> Function() appRunner}) async {
    final prefs = await SharedPreferences.getInstance();
    final enabled = prefs.getBool(_prefsKey) ?? true; // enabled by default

    if (!enabled) {
      debugPrint('Sentry disabled by user preference');
      // Run app without Sentry
      await appRunner();
      return;
    }

    await SentryFlutter.init(
      (options) {
        options.dsn = const String.fromEnvironment('SENTRY_DSN', defaultValue: '');
        options.tracesSampleRate = 0.1;
        options.debug = kDebugMode;
        // You can add environment, release, etc. from build config
      },
      appRunner: appRunner,
    );
  }

  /// Toggle reporting preference
  static Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefsKey, enabled);
  }

  /// Read user preference
  static Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_prefsKey) ?? true;
  }

  /// Capture an exception manually
  static Future<void> captureException(dynamic error, {dynamic stackTrace}) async {
    if (!await isEnabled()) return;
    await Sentry.captureException(error, stackTrace: stackTrace);
  }
}
