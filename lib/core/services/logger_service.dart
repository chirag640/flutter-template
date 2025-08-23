import 'package:logger/logger.dart';

/// Centralized logging service for the application
/// Provides colored, formatted logs with timestamps and emojis
final AppLogger log = AppLogger._();

class AppLogger {
  static final AppLogger _instance = AppLogger._();
  factory AppLogger() => _instance;
  AppLogger._();

  late final Logger _logger;

  /// Initialize logger with custom configuration
  void initialize() {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        excludePaths: ['package:flutter/'],
      ),
      filter: ProductionFilter(),
    );
  }

  /// Reconfigure logger with a minimum level. Call at runtime to change verbosity.
  void setLevel(Level minLevel) {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        excludePaths: ['package:flutter/'],
      ),
      filter: _LevelFilter(minLevel),
    );
  }

  /// Current minimum logging level (derived from filter when possible)
  Level get currentLevel => Logger.level;

  /// Log verbose message
  void v(dynamic message, [dynamic error, StackTrace? stackTrace]) {
  _logger.v(message, error: error, stackTrace: stackTrace);
  }

  /// Log debug message
  void d(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  /// Log info message
  void i(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  /// Log warning message
  void w(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// Log error message
  void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// Log fatal message
  void f(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }
}

/// Production log filter - only shows warnings and errors in release mode
class ProductionFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // In debug mode, show all logs
    assert(() {
      return true;
    }());
    
    // In release mode, only show warnings and errors
    return event.level.index >= Level.warning.index;
  }
}

/// Simple level-based filter to allow runtime reconfiguration
class _LevelFilter extends LogFilter {
  final Level minLevel;
  _LevelFilter(this.minLevel);

  @override
  bool shouldLog(LogEvent event) => event.level.index >= minLevel.index;
}
