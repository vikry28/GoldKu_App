import 'package:dio/dio.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/config/env.dart';

/// Remote data source for fetching currency exchange rates
abstract class CurrencyRemoteDataSource {
  /// Get exchange rates from base currency to target currencies
  Future<Map<String, double>> getExchangeRates(
    String baseCurrency,
    List<String> targets,
  );

  /// Get single exchange rate
  Future<double> getExchangeRate(String from, String to);
}

class CurrencyRemoteDataSourceImpl implements CurrencyRemoteDataSource {
  final Dio _dio;

  // Fallback rates (relative to USD) - Updated with more accurate values
  // These rates should be updated periodically for better accuracy
  static const Map<String, double> _fallbackRates = {
    'USD': 1.0,
    'IDR': 15800.0, // More accurate IDR rate
    'EUR': 0.92,
    'GBP': 0.79,
    'JPY': 149.0,
    'SGD': 1.34,
    'MYR': 4.47,
    'THB': 35.50,
    'CNY': 7.24,
    'AUD': 1.52,
  };

  CurrencyRemoteDataSourceImpl(this._dio);

  @override
  Future<Map<String, double>> getExchangeRates(
    String baseCurrency,
    List<String> targets,
  ) async {
    try {
      final apiKey = Env.currencyApiKey;
      if (apiKey.isEmpty) {
        AppLogger.warning('Currency API Key is empty! Using fallback rates.');
        return _getFallbackRates(baseCurrency, targets);
      }

      final response = await _dio.get(
        '/v3/latest',
        queryParameters: {
          'base_currency': baseCurrency,
          'currencies': targets.join(','),
        },
        options: Options(headers: {'apikey': apiKey}),
      );

      final data = response.data;
      if (data == null || data['data'] == null) {
        throw Exception('Invalid response from Currency API');
      }

      final Map<String, dynamic> ratesData = data['data'];
      final Map<String, double> result = {};

      for (var target in targets) {
        if (ratesData.containsKey(target)) {
          result[target] = (ratesData[target]['value'] as num).toDouble();
          AppLogger.info(
            'Exchange Rate $baseCurrency to $target: ${result[target]}',
          );
        }
      }

      if (result.isEmpty) {
        AppLogger.warning('No rates returned, using fallback');
        return _getFallbackRates(baseCurrency, targets);
      }

      return result;
    } on DioException catch (e) {
      AppLogger.error('Currency API Dio Error: ${e.message}', e, e.stackTrace);
      return _getFallbackRates(baseCurrency, targets);
    } catch (e, stack) {
      AppLogger.error('Currency API Error: $e', e, stack);
      return _getFallbackRates(baseCurrency, targets);
    }
  }

  @override
  Future<double> getExchangeRate(String from, String to) async {
    final rates = await getExchangeRates(from, [to]);
    return rates[to] ?? 1.0;
  }

  /// Get fallback rates when API fails
  Map<String, double> _getFallbackRates(
    String baseCurrency,
    List<String> targets,
  ) {
    final base = baseCurrency.toUpperCase();
    final baseRate = _fallbackRates[base] ?? 1.0;

    final Map<String, double> result = {};

    for (var target in targets) {
      final t = target.toUpperCase();
      final targetRate = _fallbackRates[t] ?? 1.0;

      // Calculate cross rate: (targetRate / baseRate)
      result[target] = targetRate / baseRate;
    }

    return result;
  }
}
