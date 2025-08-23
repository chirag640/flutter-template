import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'logger_service.dart';
import 'token_storage.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// HTTP API service for handling network requests
/// Provides GET, POST, PUT, DELETE methods with error handling
class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  late Dio _dio;
  
  /// Base URL for API endpoints
  static const String baseUrl = 'https://api.example.com';
  
  /// Connection timeout in milliseconds
  static const int connectTimeout = 30000;
  
  /// Receive timeout in milliseconds
  static const int receiveTimeout = 30000;

  /// Initialize the API service with configuration
  void initialize({
    String? customBaseUrl,
    Map<String, String>? headers,
  }) {
    _dio = Dio(
      BaseOptions(
        baseUrl: customBaseUrl ?? baseUrl,
        connectTimeout: Duration(milliseconds: connectTimeout),
        receiveTimeout: Duration(milliseconds: receiveTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          ...?headers,
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_createLoggingInterceptor());
  _dio.interceptors.add(_AuthInterceptor());
    _dio.interceptors.add(_createErrorInterceptor());
  }

  /// Create logging interceptor for debugging
  Interceptor _createLoggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) {
          log.d('🌐 REQUEST: ${options.method} ${options.path}');
          log.d('Headers: ${options.headers}');
          if (options.data != null) {
            log.d('Data: ${options.data}');
          }
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          log.d('✅ RESPONSE: ${response.statusCode} ${response.requestOptions.path}');
          log.d('Data: ${response.data}');
        }
        handler.next(response);
      },
      onError: (error, handler) {
        if (kDebugMode) {
          log.e('❌ ERROR: ${error.requestOptions.path}');
          log.e('Status: ${error.response?.statusCode}');
          log.e('Message: ${error.message}');
        }
        // Report to Sentry if available and user has enabled reporting
        try {
          Sentry.captureException(error, stackTrace: error.stackTrace);
        } catch (_) {}
        handler.next(error);
      },
    );
  }

// ...existing code...

  /// Create error handling interceptor
  Interceptor _createErrorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        final apiError = _handleDioError(error);
        handler.reject(
          DioException(
            requestOptions: error.requestOptions,
            error: apiError,
            response: error.response,
            type: error.type,
          ),
        );
      },
    );
  }

  /// Handle and transform Dio errors into user-friendly messages
  ApiError _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(
          message: 'Connection timeout. Please check your internet connection.',
          type: ApiErrorType.network,
        );
      case DioExceptionType.sendTimeout:
        return ApiError(
          message: 'Send timeout. Please try again.',
          type: ApiErrorType.network,
        );
      case DioExceptionType.receiveTimeout:
        return ApiError(
          message: 'Receive timeout. Please try again.',
          type: ApiErrorType.network,
        );
      case DioExceptionType.badResponse:
        return _handleStatusCodeError(error);
      case DioExceptionType.cancel:
        return ApiError(
          message: 'Request was cancelled.',
          type: ApiErrorType.cancelled,
        );
      case DioExceptionType.unknown:
        return ApiError(
          message: 'Network error. Please check your connection.',
          type: ApiErrorType.network,
        );
      default:
        return ApiError(
          message: 'An unexpected error occurred.',
          type: ApiErrorType.unknown,
        );
    }
  }

  /// Handle status code specific errors
  ApiError _handleStatusCodeError(DioException error) {
    final statusCode = error.response?.statusCode;
    switch (statusCode) {
      case 400:
        return ApiError(
          message: 'Bad request. Please check your input.',
          type: ApiErrorType.badRequest,
        );
      case 401:
        return ApiError(
          message: 'Unauthorized. Please login again.',
          type: ApiErrorType.unauthorized,
        );
      case 403:
        return ApiError(
          message: 'Access forbidden.',
          type: ApiErrorType.forbidden,
        );
      case 404:
        return ApiError(
          message: 'Resource not found.',
          type: ApiErrorType.notFound,
        );
      case 500:
        return ApiError(
          message: 'Server error. Please try again later.',
          type: ApiErrorType.serverError,
        );
      default:
        return ApiError(
          message: 'HTTP error: $statusCode',
          type: ApiErrorType.httpError,
        );
    }
  }

  /// Generic GET request
  Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return ApiResponse.success(
        data: fromJson != null ? fromJson(response.data) : response.data,
        statusCode: response.statusCode ?? 200,
      );
    } on DioException catch (e) {
      return ApiResponse.error(e.error as ApiError);
    } catch (e) {
      return ApiResponse.error(
        ApiError(
          message: e.toString(),
          type: ApiErrorType.unknown,
        ),
      );
    }
  }

  /// Generic POST request
  Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return ApiResponse.success(
        data: fromJson != null ? fromJson(response.data) : response.data,
        statusCode: response.statusCode ?? 201,
      );
    } on DioException catch (e) {
      return ApiResponse.error(e.error as ApiError);
    } catch (e) {
      return ApiResponse.error(
        ApiError(
          message: e.toString(),
          type: ApiErrorType.unknown,
        ),
      );
    }
  }

  /// Generic PUT request
  Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return ApiResponse.success(
        data: fromJson != null ? fromJson(response.data) : response.data,
        statusCode: response.statusCode ?? 200,
      );
    } on DioException catch (e) {
      return ApiResponse.error(e.error as ApiError);
    } catch (e) {
      return ApiResponse.error(
        ApiError(
          message: e.toString(),
          type: ApiErrorType.unknown,
        ),
      );
    }
  }

  /// Generic DELETE request
  Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return ApiResponse.success(
        data: fromJson != null ? fromJson(response.data) : response.data,
        statusCode: response.statusCode ?? 200,
      );
    } on DioException catch (e) {
      return ApiResponse.error(e.error as ApiError);
    } catch (e) {
      return ApiResponse.error(
        ApiError(
          message: e.toString(),
          type: ApiErrorType.unknown,
        ),
      );
    }
  }

  /// Set authorization token
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  /// Remove authorization token
  void removeAuthToken() {
    _dio.options.headers.remove('Authorization');
  }

  /// Update base URL
  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }
}

/// Interceptor that injects Authorization header when token exists
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final token = await TokenStorage.readToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      // ignore token read errors
    }
    handler.next(options);
  }
}

/// API response wrapper
class ApiResponse<T> {
  final T? data;
  final ApiError? error;
  final int statusCode;
  final bool isSuccess;

  ApiResponse._({
    this.data,
    this.error,
    required this.statusCode,
    required this.isSuccess,
  });

  factory ApiResponse.success({
    required T data,
    required int statusCode,
  }) {
    return ApiResponse._(
      data: data,
      statusCode: statusCode,
      isSuccess: true,
    );
  }

  factory ApiResponse.error(ApiError error) {
    return ApiResponse._(
      error: error,
      statusCode: 0,
      isSuccess: false,
    );
  }
}

/// API error model
class ApiError {
  final String message;
  final ApiErrorType type;
  final Map<String, dynamic>? details;

  ApiError({
    required this.message,
    required this.type,
    this.details,
  });

  @override
  String toString() => 'ApiError: $message';
}

/// API error types
enum ApiErrorType {
  network,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  serverError,
  httpError,
  cancelled,
  unknown,
}
