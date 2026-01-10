import 'package:dio/dio.dart';

import '../../../../core/config/env.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/logger.dart';

class CurrencyService {
  final Dio _dio;

  static final CurrencyService _instance = CurrencyService._internal();
  factory CurrencyService() => _instance;
  CurrencyService._internal()
    : _dio = Dio(
        BaseOptions(
          baseUrl: 'https://api.currencyapi.com',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  /// Fetch latest exchange rates from API with retry logic
  /// Returns map of currency code to rate (relative to base currency)
  Future<Map<String, double>> fetchExchangeRates({
    String baseCurrency = 'USD',
    List<String>? targetCurrencies,
    int maxRetries = 3,
  }) async {
    final targets = targetCurrencies ?? ['IDR', 'EUR', 'GBP', 'JPY', 'SGD'];

    for (int attempt = 1; attempt <= maxRetries; attempt++) {
      try {
        final apiKey = Env.currencyApiKey;
        if (apiKey.isEmpty || apiKey == 'PLACEHOLDER') {
          AppLogger.warning(
            'Currency API Key is missing or placeholder. Using local rates.',
          );
          return _getLocalRates(baseCurrency, targets);
        }

        AppLogger.info(
          'Fetching currency rates from API (attempt $attempt/$maxRetries)...',
        );

        final response = await _dio.get(
          '/v3/latest',
          queryParameters: {
            'apikey': apiKey,
            'base_currency': baseCurrency,
            'currencies': targets.join(','),
          },
        );

        if (response.statusCode == 200 && response.data != null) {
          final data = response.data['data'];
          if (data != null && data is Map) {
            final Map<String, double> rates = {};

            for (var currency in targets) {
              if (data[currency] != null && data[currency]['value'] != null) {
                final double rate = (data[currency]['value'] as num).toDouble();
                rates[currency] = rate;

                // Update CurrencyFormatter cache
                CurrencyFormatter.setExchangeRate(
                  rate,
                  targetCurrency: currency,
                );

                AppLogger.info(
                  'Currency Rate Updated: 1 $baseCurrency = $rate $currency',
                );
              }
            }

            if (rates.isNotEmpty) {
              return rates;
            }
          }
        }

        // If we get here, response was not successful
        if (attempt < maxRetries) {
          AppLogger.warning('API response invalid, retrying...');
          await Future.delayed(Duration(seconds: attempt * 2));
          continue;
        }
      } on DioException catch (e) {
        AppLogger.error(
          'API request failed (attempt $attempt/$maxRetries): ${e.message}',
          e,
          e.stackTrace,
        );

        if (attempt < maxRetries) {
          await Future.delayed(Duration(seconds: attempt * 2));
          continue;
        }
      } catch (e, st) {
        AppLogger.error(
          'Unexpected error fetching currency rate (attempt $attempt/$maxRetries)',
          e,
          st,
        );

        if (attempt < maxRetries) {
          await Future.delayed(Duration(seconds: attempt * 2));
          continue;
        }
      }
    }

    // All retries failed, use local rates
    AppLogger.warning('All API attempts failed. Using local rates.');
    return _getLocalRates(baseCurrency, targets);
  }

  /// Fetch single exchange rate (USD to target)
  Future<double> fetchExchangeRate({String targetCurrency = 'IDR'}) async {
    final rates = await fetchExchangeRates(
      baseCurrency: 'USD',
      targetCurrencies: [targetCurrency],
    );

    return rates[targetCurrency] ?? CurrencyFormatter.exchangeRate;
  }

  /// Get local fallback rates
  Map<String, double> _getLocalRates(
    String baseCurrency,
    List<String> targets,
  ) {
    final Map<String, double> localRates = {
      'USD': 1.0,
      'IDR': 15800.0,
      'EUR': 0.92,
      'GBP': 0.79,
      'JPY': 149.0,
      'SGD': 1.34,
      'MYR': 4.47,
      'THB': 35.50,
      'CNY': 7.24,
      'AUD': 1.52,
    };

    final base = baseCurrency.toUpperCase();
    final baseRate = localRates[base] ?? 1.0;
    final Map<String, double> result = {};

    for (var target in targets) {
      final t = target.toUpperCase();
      final targetRate = localRates[t] ?? 1.0;

      // Calculate cross rate
      result[target] = targetRate / baseRate;

      // Update CurrencyFormatter cache
      CurrencyFormatter.setExchangeRate(
        result[target]!,
        targetCurrency: target,
      );
    }

    AppLogger.info('Using local fallback rates for $baseCurrency');
    return result;
  }
}
