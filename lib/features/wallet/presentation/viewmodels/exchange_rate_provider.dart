import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/core/utils/currency_formatter.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';

part 'exchange_rate_provider.g.dart';

@riverpod
class ExchangeRate extends _$ExchangeRate {
  @override
  Future<double> build() async {
    final account = ref.watch(accountViewModelProvider);
    final currency = account.currency;

    if (currency.toUpperCase() == 'IDR') {
      return CurrencyFormatter.exchangeRate;
    }

    return CurrencyFormatter.convert(1, 'USD', 'USD');
  }
}
