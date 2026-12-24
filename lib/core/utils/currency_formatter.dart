import 'package:intl/intl.dart';

/// Centralized currency formatting and conversion utility
/// Supports IDR, USD, and other currencies with real-time exchange rates
class CurrencyFormatter {
  CurrencyFormatter._();

  static const String localeID = 'id';
  static const String localeEN = 'en';

  // Default fallback rate (USD to IDR) - Updated for better accuracy
  static const double _defaultExchangeRate = 16842.65;

  // Current exchange rate (USD to target currency)
  static double _exchangeRate = _defaultExchangeRate;

  // Cache for multiple currency rates (base: USD)
  // These are fallback rates when API is unavailable
  static final Map<String, double> _currencyRates = {
    'USD': 1.0,
    'IDR': _defaultExchangeRate,
    'EUR': 0.92,
    'GBP': 0.79,
    'JPY': 149.0,
    'SGD': 1.34,
    'MYR': 4.47,
    'THB': 35.50,
    'CNY': 7.24,
    'AUD': 1.52,
  };

  /// Set exchange rate for USD to target currency
  static void setExchangeRate(double rate, {String targetCurrency = 'IDR'}) {
    if (rate > 0) {
      _currencyRates[targetCurrency.toUpperCase()] = rate;
      if (targetCurrency.toUpperCase() == 'IDR') {
        _exchangeRate = rate;
      }
    }
  }

  /// Get current exchange rate
  static double get exchangeRate => _exchangeRate;

  /// Get exchange rate for specific currency pair
  static double getRate(String from, String to) {
    final f = from.toUpperCase();
    final t = to.toUpperCase();

    if (f == t) return 1.0;

    // All rates in _currencyRates are USD-based (base: USD, e.g. 1 USD = 15800 IDR)
    final fromRateToUsd =
        _currencyRates[f] ?? (f == 'IDR' ? _defaultExchangeRate : 1.0);
    final toRateToUsd =
        _currencyRates[t] ?? (t == 'IDR' ? _defaultExchangeRate : 1.0);

    // If we want to convert from IDR (15800) to USD (1)
    // Formula: value * (toRate / fromRate) -> 50000 * (1 / 15800) = 3.16 USD
    return toRateToUsd / fromRateToUsd;
  }

  /// Convert amount from one currency to another
  static double convert(num amount, String from, String to, {double? rate}) {
    final f = from.toUpperCase();
    final t = to.toUpperCase();

    if (f == t) return amount.toDouble();

    // Use provided rate or calculate from cache
    final conversionRate = rate ?? getRate(f, t);
    return amount * conversionRate;
  }

  /// Format amount in specified currency
  static String format(
    num amount, {
    String? locale,
    String? currencyCode,
    String? fromCurrency,
  }) {
    final targetCode = currencyCode?.toUpperCase() ?? 'IDR';
    double valueToFormat = amount.toDouble();

    // Convert if source currency is different
    if (fromCurrency != null && fromCurrency.toUpperCase() != targetCode) {
      valueToFormat = convert(amount, fromCurrency, targetCode);
    }

    // Format based on currency
    if (targetCode == 'IDR') {
      // Round to nearest integer for IDR display
      final roundedValue = valueToFormat.round();
      final formatter = NumberFormat.currency(
        locale: 'id_ID',
        symbol: 'Rp ',
        decimalDigits: 0,
      );
      return formatter.format(roundedValue);
    } else if (targetCode == 'USD') {
      final formatter = NumberFormat.currency(
        locale: 'en_US',
        symbol: '\$',
        decimalDigits: 2,
      );
      // Standard US format: $1,234.56
      return formatter.format(valueToFormat);
    }

    // Generic currency formatting
    return NumberFormat.simpleCurrency(
      locale: locale ?? localeID,
      name: targetCode,
    ).format(valueToFormat);
  }

  /// Quick format to IDR
  static String toIDR(num amount, {String? fromCurrency}) {
    return format(amount, currencyCode: 'IDR', fromCurrency: fromCurrency);
  }

  /// Quick format to USD
  static String toUSD(num amount, {String? fromCurrency}) {
    return format(amount, currencyCode: 'USD', fromCurrency: fromCurrency);
  }

  /// Format in compact notation (e.g., 1.5M, 2.3K)
  static String formatCompact(
    num amount, {
    String? locale,
    String? currencyCode,
    String? fromCurrency,
  }) {
    final targetCode = currencyCode?.toUpperCase() ?? 'IDR';
    double valueToFormat = amount.toDouble();

    if (fromCurrency != null && fromCurrency.toUpperCase() != targetCode) {
      valueToFormat = convert(amount, fromCurrency, targetCode);
    }

    final effectiveLocale = locale == 'en' ? 'en_US' : 'id_ID';
    final formatter = NumberFormat.compactCurrency(
      locale: effectiveLocale,
      symbol: targetCode == 'IDR' ? 'Rp ' : '\$',
      decimalDigits: targetCode == 'IDR' ? 0 : 2,
    );
    return formatter.format(valueToFormat);
  }

  /// Format gold weight in grams
  static String toGram(num amount, {int fractionDigits = 4, String? locale}) {
    final effectiveLocale = locale == 'en' ? 'en_US' : 'id_ID';
    final formatter = NumberFormat.decimalPattern(effectiveLocale);
    formatter.minimumFractionDigits = fractionDigits;
    formatter.maximumFractionDigits = fractionDigits;
    return '${formatter.format(amount)} gr';
  }

  /// Parse formatted currency string to number
  static num parse(String value, String currencyCode, String locale) {
    try {
      final code = currencyCode.toUpperCase();

      if (code == 'IDR') {
        // Remove all non-digits for IDR
        final clean = value.replaceAll(RegExp(r'[^0-9]'), '');
        return num.tryParse(clean) ?? 0;
      } else if (code == 'USD') {
        // Keep decimal point for USD
        final clean = value.replaceAll(RegExp(r'[^0-9.]'), '');
        return num.tryParse(clean) ?? 0;
      }

      // Generic parsing
      final clean = value.replaceAll(RegExp(r'[^0-9.,]'), '');
      final normalized = clean.replaceAll(',', '.');
      return num.tryParse(normalized) ?? 0;
    } catch (_) {
      return 0;
    }
  }

  /// Calculate gold price per gram from XAU/USD (troy ounce)
  static double goldPricePerGram(double xauUsd, String targetCurrency) {
    const double troyOunceToGram = 31.1035;
    final pricePerGramUsd = xauUsd / troyOunceToGram;

    if (targetCurrency.toUpperCase() == 'USD') {
      return pricePerGramUsd;
    }

    return convert(pricePerGramUsd, 'USD', targetCurrency);
  }

  /// Reset to default values
  static void reset() {
    _exchangeRate = _defaultExchangeRate;
    _currencyRates.clear();
    _currencyRates['USD'] = 1.0;
    _currencyRates['IDR'] = _defaultExchangeRate;
  }
}
