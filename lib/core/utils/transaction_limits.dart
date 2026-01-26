import 'currency_formatter.dart';

/// Centralized transaction limits for various currencies
class TransactionLimits {
  TransactionLimits._();

  // --- Wallet Limits (IDR) ---
  static const int minTopUpIDR = 10000; // Rp 10.000
  static const int maxTopUpIDR = 50000000; // Rp 50 Juta

  static const int minWithdrawIDR = 50000; // Rp 50.000
  static const int maxWithdrawIDR = 100000000; // Rp 100 Juta

  static const int minTransferIDR = 10000; // Rp 10.000
  static const int maxTransferIDR = 50000000; // Rp 50 Juta

  // --- Wallet Limits (USD) ---
  static const double minTopUpUSD = 1.0; // $1
  static const double maxTopUpUSD = 3500.0; // ~$50m IDR

  static const double minWithdrawUSD = 5.0; // $5
  static const double maxWithdrawUSD = 7000.0; // ~$100m IDR

  static const double minTransferUSD = 1.0; // $1
  static const double maxTransferUSD = 3500.0; // ~$50m IDR

  // --- Gold Limits (Grams) ---
  static const double minGoldGram = 0.0001; // 0.0001 gram (Rp 100 - Rp 200)
  static const double maxGoldGram = 1000.0; // 1 kg

  /// Validates a transaction amount based on currency and type
  /// Throws an [ArgumentError] if the amount is outside allowed limits
  static void validateAmount(num amount, String currency, String type) {
    final cur = currency.toUpperCase();
    num min = 0;
    num max = 0;

    switch (type.toLowerCase()) {
      case 'topup':
        if (cur == 'IDR') {
          min = minTopUpIDR;
          max = maxTopUpIDR;
        } else {
          min = minTopUpUSD;
          max = maxTopUpUSD;
        }
        break;
      case 'withdrawal':
      case 'withdraw':
        if (cur == 'IDR') {
          min = minWithdrawIDR;
          max = maxWithdrawIDR;
        } else {
          min = minWithdrawUSD;
          max = maxWithdrawUSD;
        }
        break;
      case 'transfer':
        if (cur == 'IDR') {
          min = minTransferIDR;
          max = maxTransferIDR;
        } else {
          min = minTransferUSD;
          max = maxTransferUSD;
        }
        break;
      default:
        return; // No limits for other types yet
    }

    if (amount < min) {
      throw Exception(
        'Minimum $type amount is ${CurrencyFormatter.format(min, currencyCode: cur)}',
      );
    }
    if (amount > max) {
      throw Exception(
        'Maximum $type amount is ${CurrencyFormatter.format(max, currencyCode: cur)}',
      );
    }
  }

  /// Validates gold weight In grams
  static void validateGold(double grams, String action) {
    if (grams < minGoldGram) {
      throw Exception(
        'Minimum gold $action is ${CurrencyFormatter.toGram(minGoldGram)}',
      );
    }
    if (grams > maxGoldGram) {
      throw Exception(
        'Maximum gold $action is ${CurrencyFormatter.toGram(maxGoldGram)}',
      );
    }
  }
}
