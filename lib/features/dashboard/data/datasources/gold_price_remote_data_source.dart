import 'package:dio/dio.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/config/env.dart';
import '../models/metals_dev_response.dart';

/// Remote data source for fetching gold prices from metals.dev API
abstract class GoldPriceRemoteDataSource {
  /// Fetch latest gold price in USD (XAU/USD)
  Future<double> getGoldPriceUSD();

  /// Fetch gold price in specific currency
  Future<Map<String, double>> getGoldPrices(String targetCurrency);
}

class GoldPriceRemoteDataSourceImpl implements GoldPriceRemoteDataSource {
  final Dio _dio;

  // Fallback price in case API fails
  static const double _fallbackGoldPriceUSD = 2000.0;

  GoldPriceRemoteDataSourceImpl(this._dio);

  @override
  Future<double> getGoldPriceUSD() async {
    try {
      final apiKey = Env.apiKeyGold;
      if (apiKey.isEmpty) {
        AppLogger.error('Gold API Key is empty! Using fallback price.');
        return _fallbackGoldPriceUSD;
      }

      final response = await _dio.get(
        '/latest',
        queryParameters: {
          'api_key': apiKey,
          'currency': 'USD',
          'unit': 'toz', // Troy ounce
        },
      );

      final data = response.data;
      if (data == null) {
        throw Exception('API returned empty response');
      }

      final metalsResponse = MetalsDevResponse.fromJson(data);

      if (metalsResponse.status != 'success') {
        throw Exception('API Error: ${metalsResponse.status}');
      }

      final xauUsd = metalsResponse.metals['gold'];
      if (xauUsd == null) {
        throw Exception('Gold price not found in response');
      }

      AppLogger.info('Gold Price (XAU/USD): \$$xauUsd');
      return xauUsd;
    } on DioException catch (e) {
      AppLogger.error(
        'Dio Error fetching gold price: ${e.message}',
        e,
        e.stackTrace,
      );
      return _fallbackGoldPriceUSD;
    } catch (e, stack) {
      AppLogger.error('Error fetching gold price: $e', e, stack);
      return _fallbackGoldPriceUSD;
    }
  }

  @override
  Future<Map<String, double>> getGoldPrices(String targetCurrency) async {
    try {
      final apiKey = Env.apiKeyGold;
      if (apiKey.isEmpty) {
        throw Exception('Gold API Key is empty');
      }

      // Fetch USD price
      final xauUsd = await getGoldPriceUSD();

      // If target is USD, return immediately
      if (targetCurrency.toUpperCase() == 'USD') {
        return {'XAU_USD': xauUsd, 'USD_TARGET': 1.0};
      }

      // Fetch price in target currency to derive exchange rate
      final responseTarget = await _dio.get(
        '/latest',
        queryParameters: {
          'api_key': apiKey,
          'currency': targetCurrency,
          'unit': 'toz',
        },
      );

      final dataTarget = responseTarget.data;
      final responseTargetObj = MetalsDevResponse.fromJson(dataTarget);

      final xauTarget = responseTargetObj.metals['gold'];
      if (xauTarget != null && xauUsd > 0) {
        // Calculate implicit exchange rate
        final usdToTarget = xauTarget / xauUsd;
        AppLogger.info('Derived USD to $targetCurrency rate: $usdToTarget');

        return {'XAU_USD': xauUsd, 'USD_TARGET': usdToTarget};
      }

      // Fallback: return USD price with default rate
      return {'XAU_USD': xauUsd, 'USD_TARGET': 1.0};
    } on DioException catch (e) {
      AppLogger.error('Dio Error: ${e.message}', e, e.stackTrace);
      if (e.response != null) {
        AppLogger.error('Response Content: ${e.response?.data}');
      }
      rethrow;
    } catch (e, stack) {
      AppLogger.error('Unexpected Error: $e', e, stack);
      rethrow;
    }
  }
}
