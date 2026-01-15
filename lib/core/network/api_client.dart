import 'package:dio/dio.dart';
import '../utils/logger.dart';

/// Centralized API Client configuration
class ApiClient {
  static Dio createDio({
    required String baseUrl,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Map<String, dynamic>? headers,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout ?? const Duration(seconds: 30),
        receiveTimeout: receiveTimeout ?? const Duration(seconds: 30),
        headers: headers ?? {'Content-Type': 'application/json'},
      ),
    );

    // List of sensitive keys to mask
    const sensitiveKeys = {
      'apikey',
      'api_key',
      'key',
      'token',
      'authorization',
      'auth',
      'password',
      'secret',
    };

    String maskSensitiveData(String source) {
      var redacted = source;
      for (final key in sensitiveKeys) {
        // Mask query parameters in URI: key=value
        // Using word boundary \b to ensure we match the exact key name
        final regExp = RegExp('(\\b$key\\b)=([^&]+)', caseSensitive: false);
        redacted = redacted.replaceAllMapped(regExp, (match) {
          return '${match.group(1)}=***';
        });
      }
      return redacted;
    }

    // Add interceptors for logging
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final maskedUri = maskSensitiveData(options.uri.toString());
          AppLogger.debug('REQUEST[${options.method}] => $maskedUri');

          // Log headers but mask sensitive ones
          final maskedHeaders = Map<String, dynamic>.from(options.headers);
          maskedHeaders.forEach((key, value) {
            if (sensitiveKeys.contains(key.toLowerCase())) {
              maskedHeaders[key] = '***';
            }
          });
          if (maskedHeaders.isNotEmpty) {
            AppLogger.debug('HEADERS => $maskedHeaders');
          }

          return handler.next(options);
        },
        onResponse: (response, handler) {
          final maskedUri = maskSensitiveData(
            response.requestOptions.uri.toString(),
          );
          AppLogger.debug('RESPONSE[${response.statusCode}] => $maskedUri');
          return handler.next(response);
        },
        onError: (error, handler) {
          final maskedUri = maskSensitiveData(
            error.requestOptions.uri.toString(),
          );
          AppLogger.error(
            'ERROR[${error.response?.statusCode}] => $maskedUri',
            error,
            error.stackTrace,
          );
          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}
