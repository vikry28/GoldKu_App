import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/currency_formatter.dart';
import '../../features/dashboard/presentation/viewmodels/dashboard_di.dart';
import '../../features/account/presentation/viewmodels/account_view_model.dart';
import '../utils/logger.dart';

part 'currency_provider.g.dart';

/// Provider for real-time currency exchange rate
/// Automatically updates every 5 minutes and when currency changes
@Riverpod(keepAlive: true)
class CurrencyNotifier extends _$CurrencyNotifier {
  Timer? _timer;
  String? _currentCurrency;
  DateTime? _lastFetchTime;

  @override
  double build() {
    // Only watch the currency string to prevent unnecessary rebuilds
    final targetCurrency = ref.watch(
      accountViewModelProvider.select((state) => state.currency),
    );

    _setupTimer(targetCurrency);

    // Initial fetch if currency changed or data stale
    if (_currentCurrency != targetCurrency || _shouldFetch()) {
      _currentCurrency = targetCurrency;
      Future.microtask(() => _fetchRate(targetCurrency));
    }

    return CurrencyFormatter.exchangeRate;
  }

  void _setupTimer(String targetCurrency) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(minutes: 5), (_) {
      _fetchRate(targetCurrency);
    });
    ref.onDispose(() => _timer?.cancel());
  }

  bool _shouldFetch() {
    if (_lastFetchTime == null) return true;
    return DateTime.now().difference(_lastFetchTime!) >
        const Duration(minutes: 5);
  }

  Future<void> _fetchRate(String targetCurrency) async {
    if (targetCurrency == 'USD') {
      state = 1.0;
      CurrencyFormatter.setExchangeRate(1.0, targetCurrency: 'USD');
      return;
    }

    try {
      final remoteDataSource = ref.read(currencyRemoteDataSourceProvider);
      AppLogger.info('CurrencyProvider: Fetching rate for $targetCurrency...');

      final rates = await remoteDataSource.getExchangeRates('USD', [
        targetCurrency,
      ]);
      final rate = rates[targetCurrency];

      if (rate != null && rate > 0) {
        AppLogger.info('CurrencyProvider: Updated rate $rate');
        CurrencyFormatter.setExchangeRate(rate, targetCurrency: targetCurrency);
        state = rate;
        _lastFetchTime = DateTime.now();
      }
    } catch (e) {
      AppLogger.error('CurrencyProvider: Fetch failed', e);
      // Keep using cached rate
    }
  }

  Future<void> refresh() async {
    if (_currentCurrency != null) {
      await _fetchRate(_currentCurrency!);
    }
  }
}

/// Provider for currency formatter function
/// Automatically updates when currency or exchange rate changes
@riverpod
String Function(num) currencyFormatter(Ref ref) {
  final account = ref.watch(accountViewModelProvider);
  ref.watch(currencyProvider);

  return (num amount) {
    return CurrencyFormatter.format(
      amount,
      locale: account.locale.languageCode,
      currencyCode: account.currency,
    );
  };
}

/// Provider for gram formatter function
@riverpod
String Function(num, {int fractionDigits}) gramFormatter(Ref ref) {
  final account = ref.watch(accountViewModelProvider);

  return (num amount, {int fractionDigits = 4}) {
    return CurrencyFormatter.toGram(
      amount,
      fractionDigits: fractionDigits,
      locale: account.locale.languageCode,
    );
  };
}

/// Provider for converting between currencies
@riverpod
double Function(num, String, String) currencyConverter(Ref ref) {
  ref.watch(currencyProvider);

  return (num amount, String from, String to) {
    return CurrencyFormatter.convert(amount, from, to);
  };
}
