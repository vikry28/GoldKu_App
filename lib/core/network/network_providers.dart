import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'api_client.dart';

part 'network_providers.g.dart';

/// Dio instance for Gold Price API (metals.dev)
@riverpod
Dio goldPriceDio(Ref ref) {
  return ApiClient.createDio(baseUrl: 'https://api.metals.dev/v1');
}

/// Dio instance for Currency Exchange API (currencyapi.com)
@riverpod
Dio currencyExchangeDio(Ref ref) {
  return ApiClient.createDio(baseUrl: 'https://api.currencyapi.com');
}

/// Dio instance for general API calls
@riverpod
Dio generalDio(Ref ref) {
  return ApiClient.createDio(
    baseUrl: 'https://api.example.com', // Replace with your backend URL
  );
}
