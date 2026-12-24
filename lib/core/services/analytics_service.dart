import 'package:firebase_analytics/firebase_analytics.dart';
import '../utils/logger.dart';

class AnalyticsService {
  AnalyticsService._();
  static final AnalyticsService instance = AnalyticsService._();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  FirebaseAnalyticsObserver getObserver() =>
      FirebaseAnalyticsObserver(analytics: _analytics);

  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    try {
      await _analytics.logEvent(name: name, parameters: parameters);
      AppLogger.debug('Analytics: Logged event $name with params $parameters');
    } catch (e) {
      AppLogger.error('Analytics: Failed to log event $name', e);
    }
  }

  Future<void> setUserIdentifier(String userId) async {
    await _analytics.setUserId(id: userId);
  }

  Future<void> logAppOpen() async {
    await _analytics.logAppOpen();
  }

  Future<void> logError(String error, {String? stackTrace}) async {
    await logEvent(
      name: 'app_error',
      parameters: {
        'error_message': error.length > 100 ? error.substring(0, 100) : error,
        'stack_trace': stackTrace != null
            ? (stackTrace.length > 100
                  ? stackTrace.substring(0, 100)
                  : stackTrace)
            : 'none',
      },
    );
  }

  // --- Specialized Events ---

  Future<void> logLogin(String method) async {
    await _analytics.logLogin(loginMethod: method);
  }

  Future<void> logTransaction({
    required String type,
    required double amount,
    required String currency,
  }) async {
    await logEvent(
      name: 'financial_transaction',
      parameters: {'type': type, 'amount': amount, 'currency': currency},
    );
  }
}
