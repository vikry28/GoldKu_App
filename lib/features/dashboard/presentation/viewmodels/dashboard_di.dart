import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/datasources/gold_price_remote_data_source.dart';
import '../../data/datasources/currency_remote_data_source.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/get_gold_investment_usecase.dart';
import '../../../../features/portfolio/data/repositories/firebase_gold_repository.dart';
import '../../../../features/wallet/data/repositories/wallet_repository_impl.dart';
import '../../../../core/network/network_providers.dart';

part 'dashboard_di.g.dart';

/// Gold Price Remote Data Source Provider
@riverpod
GoldPriceRemoteDataSource goldPriceRemoteDataSource(Ref ref) {
  final dio = ref.watch(goldPriceDioProvider);
  return GoldPriceRemoteDataSourceImpl(dio);
}

/// Currency Remote Data Source Provider
@riverpod
CurrencyRemoteDataSource currencyRemoteDataSource(Ref ref) {
  final dio = ref.watch(currencyExchangeDioProvider);
  return CurrencyRemoteDataSourceImpl(dio);
}

/// Dashboard Repository Provider
@riverpod
DashboardRepository dashboardRepository(Ref ref) {
  final goldPriceDataSource = ref.watch(goldPriceRemoteDataSourceProvider);
  final currencyDataSource = ref.watch(currencyRemoteDataSourceProvider);
  final goldRepo = ref.watch(goldRepositoryProvider);
  final walletRepo = ref.watch(walletRepositoryProvider);

  return DashboardRepositoryImpl(
    goldPriceRemoteDataSource: goldPriceDataSource,
    currencyRemoteDataSource: currencyDataSource,
    goldRepository: goldRepo,
    walletRepository: walletRepo,
  );
}

/// Get Gold Investment Use Case Provider
@riverpod
GetGoldInvestmentUseCase getGoldInvestmentUseCase(Ref ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return GetGoldInvestmentUseCase(repository);
}

// Legacy compatibility providers (deprecated, will be removed)
@Deprecated('Use goldPriceRemoteDataSource instead')
@riverpod
Dio dashboardDio(Ref ref) {
  return ref.watch(goldPriceDioProvider);
}

@Deprecated('Use currencyRemoteDataSource instead')
@riverpod
Dio currencyDio(Ref ref) {
  return ref.watch(currencyExchangeDioProvider);
}

@Deprecated('Use goldPriceRemoteDataSource instead')
@riverpod
GoldPriceRemoteDataSource dashboardRemoteDataSource(Ref ref) {
  return ref.watch(goldPriceRemoteDataSourceProvider);
}
