import 'dart:async';

/// Simple rate limiter to prevent API spamming
class RateLimiter {
  final Map<String, DateTime> _lastCallTime = {};
  final Duration minInterval;

  RateLimiter({this.minInterval = const Duration(seconds: 1)});

  /// Throttles a function call based on a key.
  /// If the function is called too frequently, it waits for the remaining interval.
  Future<T> throttle<T>(String key, Future<T> Function() fn) async {
    final lastCall = _lastCallTime[key];
    if (lastCall != null) {
      final elapsed = DateTime.now().difference(lastCall);
      if (elapsed < minInterval) {
        final waitDuration = minInterval - elapsed;
        await Future.delayed(waitDuration);
      }
    }

    _lastCallTime[key] = DateTime.now();
    return fn();
  }

  /// Clears the rate limiter cache
  void reset() {
    _lastCallTime.clear();
  }
}
