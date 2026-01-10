import '../utils/currency_formatter.dart';
import '../utils/logger.dart';

/// Centralized service for all currency conversion operations
/// Handles both API-based and local fallback conversions
class CurrencyConversionService {
  /// Convert amount from one currency to another
  /// Uses real-time rates when available, falls back to cached rates
  static double convert({
    required num amount,
    required String fromCurrency,
    required String toCurrency,
    double? customRate,
  }) {
    try {
      if (amount == 0) return 0.0;

      final from = fromCurrency.toUpperCase();
      final to = toCurrency.toUpperCase();

      // Same currency, no conversion needed
      if (from == to) return amount.toDouble();

      // Use custom rate if provided
      if (customRate != null && customRate > 0) {
        AppLogger.info(
          'Converting $amount $from to $to using custom rate: $customRate',
        );
        return amount * customRate;
      }

      // Use CurrencyFormatter's conversion logic
      final result = CurrencyFormatter.convert(amount, from, to);

      AppLogger.info(
        'Converted $amount $from to $result $to (rate: ${CurrencyFormatter.getRate(from, to)})',
      );

      return result;
    } catch (e, st) {
      AppLogger.error('Currency conversion failed', e, st);
      return amount.toDouble(); // Return original amount on error
    }
  }

  /// Convert amount to user's preferred currency
  static double convertToUserCurrency({
    required num amount,
    required String fromCurrency,
    required String userCurrency,
  }) {
    return convert(
      amount: amount,
      fromCurrency: fromCurrency,
      toCurrency: userCurrency,
    );
  }

  /// Convert amount from user's currency to another currency
  static double convertFromUserCurrency({
    required num amount,
    required String userCurrency,
    required String toCurrency,
  }) {
    return convert(
      amount: amount,
      fromCurrency: userCurrency,
      toCurrency: toCurrency,
    );
  }

  /// Get exchange rate between two currencies
  static double getExchangeRate({
    required String fromCurrency,
    required String toCurrency,
  }) {
    try {
      final from = fromCurrency.toUpperCase();
      final to = toCurrency.toUpperCase();

      if (from == to) return 1.0;

      final rate = CurrencyFormatter.getRate(from, to);

      AppLogger.info('Exchange rate $from to $to: $rate');

      return rate;
    } catch (e, st) {
      AppLogger.error('Failed to get exchange rate', e, st);
      return 1.0;
    }
  }

  /// Format amount in target currency
  static String formatInCurrency({
    required num amount,
    required String currency,
    String? fromCurrency,
    String? locale,
  }) {
    try {
      return CurrencyFormatter.format(
        amount,
        currencyCode: currency,
        fromCurrency: fromCurrency,
        locale: locale,
      );
    } catch (e, st) {
      AppLogger.error('Currency formatting failed', e, st);
      return amount.toString();
    }
  }

  /// Validate if currency code is supported
  static bool isCurrencySupported(String currencyCode) {
    final supported = [
      'USD',
      'IDR',
      'EUR',
      'GBP',
      'JPY',
      'SGD',
      'MYR',
      'THB',
      'CNY',
      'AUD',
    ];
    return supported.contains(currencyCode.toUpperCase());
  }

  /// Get list of supported currencies
  static List<String> getSupportedCurrencies() {
    return [
      'USD',
      'IDR',
      'EUR',
      'GBP',
      'JPY',
      'SGD',
      'MYR',
      'THB',
      'CNY',
      'AUD',
    ];
  }

  /// Convert transaction data ensuring proper currency handling
  static Map<String, dynamic> convertTransactionData({
    required Map<String, dynamic> transaction,
    required String targetCurrency,
  }) {
    try {
      final transactionCopy = Map<String, dynamic>.from(transaction);
      final originalCurrency = transaction['currency'] as String? ?? 'IDR';
      final price = (transaction['price'] as num?)?.toDouble() ?? 0.0;

      if (originalCurrency.toUpperCase() != targetCurrency.toUpperCase()) {
        // Convert price to target currency
        final convertedPrice = convert(
          amount: price,
          fromCurrency: originalCurrency,
          toCurrency: targetCurrency,
        );

        transactionCopy['price'] = convertedPrice;
        transactionCopy['originalCurrency'] = originalCurrency;
        transactionCopy['originalPrice'] = price;
        transactionCopy['currency'] = targetCurrency;
        transactionCopy['converted'] = true;
      }

      return transactionCopy;
    } catch (e, st) {
      AppLogger.error('Transaction data conversion failed', e, st);
      return transaction;
    }
  }
}
