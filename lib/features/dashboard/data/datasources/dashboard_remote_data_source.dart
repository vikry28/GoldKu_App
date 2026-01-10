import 'package:dio/dio.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/config/env.dart';
import '../models/metals_dev_response.dart';

abstract class DashboardRemoteDataSource {
  Future<Map<String, double>> getLatestPrices(String targetCurrency);
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final Dio _dio;

  DashboardRemoteDataSourceImpl(this._dio);

  @override
  Future<Map<String, double>> getLatestPrices(String targetCurrency) async {
    try {
      AppLogger.info('Fetching gold prices for: $targetCurrency');

      final apiKey = Env.apiKeyGold;
      if (apiKey.isEmpty) {
        AppLogger.error('API Key Gold is empty! Check your .env file.');
        throw Exception('API Key missing');
      }

      // 1. Fetch Gold Price in USD (Base)
      final response = await _dio.get(
        '/latest',
        queryParameters: {
          'api_key': apiKey,
          'currency': 'USD', // Always get USD base first providing XAU-USD
          'unit': 'toz',
        },
      );

      final data = response.data;
      AppLogger.debug('API Response Data: $data');

      if (data == null) throw Exception('API returned empty response');

      final metalsResponse = MetalsDevResponse.fromJson(data);

      if (metalsResponse.status != 'success') {
        throw Exception('API Error: ${metalsResponse.status}');
      }

      final xauUsd = metalsResponse.metals['gold'];
      if (xauUsd == null) throw Exception('Gold price not found');

      // 2. Fetch Exchange Rate if target is different from USD
      double usdToTarget = 1.0;
      if (targetCurrency != 'USD') {
        // Metals.dev often allows getting currency rates via separate endpoint or `currencies` param
        // But for reliability with free tier or diverse endpoints, let's use the same /latest with currency=Target
        // OR check if metals.dev supports 'currencies' param in the same call.
        // Based on documentation, /latest?currency=IDR gives Gold in IDR.
        // Let's try to get Gold directly in Target Currency.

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
        if (xauTarget != null) {
          // Implicit exchange rate
          usdToTarget = xauTarget / xauUsd;
        }
      }

      return {'XAU_USD': xauUsd, 'USD_TARGET': usdToTarget};
    } on DioException catch (e) {
      AppLogger.error('Dio Error: ${e.message}', e, e.stackTrace);
      if (e.response != null) {
        AppLogger.error('Response Content: ${e.response?.data}');
      }
      throw Exception('Network Error: ${e.message}');
    } catch (e, stack) {
      AppLogger.error('Unexpected Error: $e', e, stack);
      rethrow;
    }
  }
}
