import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/features/dashboard/presentation/viewmodels/dashboard_di.dart';
import 'package:goldku_app/core/utils/logger.dart';

part 'price_provider.g.dart';

/// Provider for real-time gold price (XAU/USD)
/// Automatically updates every 1 minute
@Riverpod(keepAlive: true)
class LiveGoldPrice extends _$LiveGoldPrice {
  Timer? _timer;
  static const Duration _updateInterval = Duration(minutes: 5);
  DateTime? _lastFetchTime;
  static const Duration _minRefreshInterval = Duration(seconds: 30);

  @override
  FutureOr<double> build() async {
    AppLogger.info('Initializing LiveGoldPrice provider...');

    // Initial fetch
    final price = await _fetchPrice();

    // Setup polling timer
    _timer?.cancel();
    _timer = Timer.periodic(_updateInterval, (timer) {
      _fetchPrice();
    });

    ref.onDispose(() {
      AppLogger.info('Disposing LiveGoldPrice provider...');
      _timer?.cancel();
    });

    return price;
  }

  Future<double> _fetchPrice({bool force = false}) async {
    try {
      if (!force &&
          _lastFetchTime != null &&
          DateTime.now().difference(_lastFetchTime!) < _minRefreshInterval &&
          state.hasValue) {
        AppLogger.info('LiveGoldPrice: Using cached price (fetched recently)');
        return state.value!;
      }

      final remoteDataSource = ref.read(goldPriceRemoteDataSourceProvider);
      final price = await remoteDataSource.getGoldPriceUSD();

      _lastFetchTime = DateTime.now();
      AppLogger.info('LiveGoldPrice: Fetched price \$$price');
      state = AsyncData(price);
      return price;
    } catch (e, stack) {
      AppLogger.error('Error fetching live gold price', e, stack);

      // If we have a previous value, keep it
      if (state.hasValue) {
        AppLogger.info('Using cached price: \$${state.value}');
        return state.value!;
      }

      // Otherwise, set error state
      state = AsyncError(e, stack);
      rethrow;
    }
  }

  /// Manually refresh the price
  Future<void> refresh() async {
    await _fetchPrice(force: true);
  }
}

/// Provider for gold price per gram in user's currency
@riverpod
Future<double> goldPricePerGram(Ref ref, String currency) async {
  final xauUsdAsync = ref.watch(liveGoldPriceProvider);

  return xauUsdAsync.when(
    data: (xauUsd) {
      final remoteDataSource = ref.watch(goldPriceRemoteDataSourceProvider);

      // If currency is USD, calculate directly
      if (currency.toUpperCase() == 'USD') {
        const double troyOunceToGram = 31.1035;
        return xauUsd / troyOunceToGram;
      }

      // Otherwise, fetch the price in target currency
      return remoteDataSource.getGoldPrices(currency).then((prices) {
        final xauTarget = prices['XAU_USD'] ?? xauUsd;
        final usdToTarget = prices['USD_TARGET'] ?? 1.0;

        const double troyOunceToGram = 31.1035;
        final pricePerGramUsd = xauTarget / troyOunceToGram;

        return pricePerGramUsd * usdToTarget;
      });
    },
    loading: () => 0.0,
    error: (_, _) => 0.0,
  );
}
