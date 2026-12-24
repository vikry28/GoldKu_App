import 'package:dio/dio.dart';
import '../utils/logger.dart';
import 'rate_limiter.dart';

/// Centralized API Client configuration
class ApiClient {
  static final RateLimiter _rateLimiter = RateLimiter(
    minInterval: const Duration(milliseconds: 500),
  );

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

    // Add interceptors for retrying failed requests
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException error, handler) async {
          // Only retry on connection/timeout errors or 5xx server errors
          final shouldRetry =
              error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.sendTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.connectionError ||
              (error.response?.statusCode != null &&
                  error.response!.statusCode! >= 500);

          final options = error.requestOptions;
          final retryCount = options.extra['retryCount'] as int? ?? 0;
          const maxRetries = 3;

          if (shouldRetry && retryCount < maxRetries) {
            final nextRetryCount = retryCount + 1;
            options.extra['retryCount'] = nextRetryCount;

            // Exponential backoff delay: 1s, 2s, 4s...
            final delay = Duration(seconds: 1 * (1 << (nextRetryCount - 1)));
            AppLogger.info(
              'Retrying request [${options.method}] ${options.path} ($nextRetryCount/$maxRetries) after ${delay.inSeconds}s...',
            );

            await Future.delayed(delay);
            try {
              final response = await dio.fetch(options);
              return handler.resolve(response);
            } catch (e) {
              // If retry fails, let the error propagate
              return handler.next(error);
            }
          }

          return handler.next(error);
        },
      ),
    );

    // Add interceptors for rate limiting
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Rate limit based on host to allow parallel requests to different domains
          final host = options.uri.host;
          await _rateLimiter.throttle(host, () async {});

          return handler.next(options);
        },
      ),
    );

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
