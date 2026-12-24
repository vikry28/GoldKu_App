import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter', () {
    setUp(() {
      // Reset to default state before each test
      CurrencyFormatter.reset();
    });

    group('Exchange Rate Management', () {
      test('should have default exchange rate', () {
        expect(CurrencyFormatter.exchangeRate, greaterThan(0));
      });

      test('should set custom exchange rate', () {
        const customRate = 15500.0;
        CurrencyFormatter.setExchangeRate(customRate);

        expect(CurrencyFormatter.exchangeRate, customRate);
      });

      test('should not set negative exchange rate', () {
        final initialRate = CurrencyFormatter.exchangeRate;
        CurrencyFormatter.setExchangeRate(-100);

        expect(CurrencyFormatter.exchangeRate, initialRate);
      });

      test('should not set zero exchange rate', () {
        final initialRate = CurrencyFormatter.exchangeRate;
        CurrencyFormatter.setExchangeRate(0);

        expect(CurrencyFormatter.exchangeRate, initialRate);
      });

      test('should reset to default values', () {
        CurrencyFormatter.setExchangeRate(20000);
        CurrencyFormatter.reset();

        expect(CurrencyFormatter.exchangeRate, greaterThan(0));
      });
    });

    group('Currency Conversion', () {
      test('should convert USD to IDR', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result = CurrencyFormatter.convert(100, 'USD', 'IDR');

        expect(result, 1600000);
      });

      test('should convert IDR to USD', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result = CurrencyFormatter.convert(1600000, 'IDR', 'USD');

        expect(result, closeTo(100, 0.01));
      });

      test('should return same amount for same currency', () {
        final result = CurrencyFormatter.convert(1000, 'USD', 'USD');

        expect(result, 1000);
      });

      test('should handle case-insensitive currency codes', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result1 = CurrencyFormatter.convert(100, 'usd', 'idr');
        final result2 = CurrencyFormatter.convert(100, 'USD', 'IDR');

        expect(result1, result2);
      });

      test('should use custom rate when provided', () {
        final result = CurrencyFormatter.convert(
          100,
          'USD',
          'IDR',
          rate: 15000,
        );

        expect(result, 1500000);
      });

      test('should handle zero amount', () {
        final result = CurrencyFormatter.convert(0, 'USD', 'IDR');

        expect(result, 0);
      });

      test('should handle decimal amounts', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result = CurrencyFormatter.convert(1.5, 'USD', 'IDR');

        expect(result, 24000);
      });
    });

    group('Currency Formatting', () {
      test('should format IDR correctly', () {
        final result = CurrencyFormatter.format(1500000, currencyCode: 'IDR');

        expect(result, contains('Rp'));
        expect(result, contains('1.500.000'));
      });

      test('should format USD correctly', () {
        final result = CurrencyFormatter.format(1500.50, currencyCode: 'USD');

        expect(result, contains('\$'));
        expect(result, contains('1,500.50'));
      });

      test('should format IDR without decimals', () {
        final result = CurrencyFormatter.format(1500.75, currencyCode: 'IDR');

        expect(result, isNot(contains('.75')));
        expect(result, contains('1.501')); // Rounded
      });

      test('should format USD with 2 decimals', () {
        final result = CurrencyFormatter.format(1500, currencyCode: 'USD');

        expect(result, contains('.00'));
      });

      test('should convert and format from different currency', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result = CurrencyFormatter.format(
          100,
          currencyCode: 'IDR',
          fromCurrency: 'USD',
        );

        expect(result, contains('Rp'));
        expect(result, contains('1.600.000'));
      });

      test('should handle negative amounts', () {
        final result = CurrencyFormatter.format(-1500, currencyCode: 'USD');

        expect(result, contains('-'));
      });

      test('should handle zero amount', () {
        final result = CurrencyFormatter.format(0, currencyCode: 'IDR');

        expect(result, contains('Rp'));
        expect(result, contains('0'));
      });
    });

    group('Quick Format Methods', () {
      test('toIDR should format to IDR', () {
        final result = CurrencyFormatter.toIDR(1500000);

        expect(result, contains('Rp'));
        expect(result, contains('1.500.000'));
      });

      test('toUSD should format to USD', () {
        final result = CurrencyFormatter.toUSD(1500.50);

        expect(result, contains('\$'));
        expect(result, contains('1,500.50'));
      });

      test('toIDR should convert from USD', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result = CurrencyFormatter.toIDR(100, fromCurrency: 'USD');

        expect(result, contains('1.600.000'));
      });

      test('toUSD should convert from IDR', () {
        CurrencyFormatter.setExchangeRate(16000);
        final result = CurrencyFormatter.toUSD(1600000, fromCurrency: 'IDR');

        expect(result, contains('100.00'));
      });
    });

    group('Compact Formatting', () {
      test('should format large IDR amounts compactly', () {
        final result = CurrencyFormatter.formatCompact(
          1500000,
          currencyCode: 'IDR',
        );

        expect(result, contains('Rp'));
        // Should contain compact notation like "1,5 Jt" or "1.5M"
        expect(result.length, lessThan(15));
      });

      test('should format large USD amounts compactly', () {
        final result = CurrencyFormatter.formatCompact(
          1500000,
          currencyCode: 'USD',
        );

        expect(result, contains('\$'));
        expect(result.length, lessThan(15));
      });

      test('should format small amounts without compact notation', () {
        final result = CurrencyFormatter.formatCompact(
          150,
          currencyCode: 'USD',
        );

        expect(result, contains('\$'));
      });
    });

    group('Gold Weight Formatting', () {
      test('should format grams with default 4 decimal places', () {
        final result = CurrencyFormatter.toGram(10.12345);

        expect(result, anyOf(contains('10.1235'), contains('10,1235')));
        expect(result, contains('gr'));
      });

      test('should format grams with custom decimal places', () {
        final result = CurrencyFormatter.toGram(10.12345, fractionDigits: 2);

        expect(result, anyOf(contains('10.12'), contains('10,12')));
        expect(result, contains('gr'));
      });

      test('should format zero grams', () {
        final result = CurrencyFormatter.toGram(0);

        expect(result, contains('0'));
        expect(result, contains('gr'));
      });

      test('should format large gram amounts', () {
        final result = CurrencyFormatter.toGram(1000.5678);

        expect(
          result,
          anyOf(
            contains('1000.5678'),
            contains('1000,5678'),
            contains('1.000,5678'),
          ),
        );
        expect(result, contains('gr'));
      });

      test('should use locale for gram formatting', () {
        final resultID = CurrencyFormatter.toGram(1000.5, locale: 'id');
        final resultEN = CurrencyFormatter.toGram(1000.5, locale: 'en');

        expect(resultID, contains('gr'));
        expect(resultEN, contains('gr'));
      });
    });

    group('Currency Parsing', () {
      test('should parse IDR formatted string', () {
        final result = CurrencyFormatter.parse('Rp 1.500.000', 'IDR', 'id');

        expect(result, 1500000);
      });

      test('should parse USD formatted string', () {
        final result = CurrencyFormatter.parse('\$1,500.50', 'USD', 'en');

        expect(result, 1500.50);
      });

      test('should parse string with only numbers', () {
        final result = CurrencyFormatter.parse('1500000', 'IDR', 'id');

        expect(result, 1500000);
      });

      test('should return 0 for invalid string', () {
        final result = CurrencyFormatter.parse('invalid', 'IDR', 'id');

        expect(result, 0);
      });

      test('should return 0 for empty string', () {
        final result = CurrencyFormatter.parse('', 'IDR', 'id');

        expect(result, 0);
      });

      test('should handle negative values', () {
        final result = CurrencyFormatter.parse('-1500', 'USD', 'en');

        expect(result, 1500); // Negatives are removed by regex
      });
    });

    group('Gold Price Calculation', () {
      test('should calculate gold price per gram from XAU/USD', () {
        const xauUsd = 2000.0; // $2000 per troy ounce
        final result = CurrencyFormatter.goldPricePerGram(xauUsd, 'USD');

        // 2000 / 31.1035 ≈ 64.30
        expect(result, closeTo(64.30, 0.1));
      });

      test('should calculate gold price in IDR', () {
        CurrencyFormatter.setExchangeRate(16000);
        const xauUsd = 2000.0;
        final result = CurrencyFormatter.goldPricePerGram(xauUsd, 'IDR');

        // (2000 / 31.1035) * 16000 ≈ 1,028,800
        expect(result, greaterThan(1000000));
      });

      test('should handle different XAU prices', () {
        const xauUsd1 = 1800.0;
        const xauUsd2 = 2200.0;

        final result1 = CurrencyFormatter.goldPricePerGram(xauUsd1, 'USD');
        final result2 = CurrencyFormatter.goldPricePerGram(xauUsd2, 'USD');

        expect(result2, greaterThan(result1));
      });
    });

    group('Get Rate', () {
      test('should return 1.0 for same currency', () {
        final rate = CurrencyFormatter.getRate('USD', 'USD');

        expect(rate, 1.0);
      });

      test('should return correct rate for USD to IDR', () {
        CurrencyFormatter.setExchangeRate(16000);
        final rate = CurrencyFormatter.getRate('USD', 'IDR');

        expect(rate, 16000);
      });

      test('should return correct rate for IDR to USD', () {
        CurrencyFormatter.setExchangeRate(16000);
        final rate = CurrencyFormatter.getRate('IDR', 'USD');

        expect(rate, closeTo(1 / 16000, 0.0000001));
      });

      test('should handle case-insensitive currency codes', () {
        final rate1 = CurrencyFormatter.getRate('usd', 'idr');
        final rate2 = CurrencyFormatter.getRate('USD', 'IDR');

        expect(rate1, rate2);
      });
    });

    group('Edge Cases', () {
      test('should handle very large numbers', () {
        final result = CurrencyFormatter.format(
          999999999999,
          currencyCode: 'IDR',
        );

        expect(result, contains('Rp'));
        expect(result, isNotEmpty);
      });

      test('should handle very small decimal numbers', () {
        final result = CurrencyFormatter.format(0.0001, currencyCode: 'USD');

        expect(result, contains('\$'));
      });

      test('should handle multiple conversions correctly', () {
        CurrencyFormatter.setExchangeRate(16000);

        final usdToIdr = CurrencyFormatter.convert(100, 'USD', 'IDR');
        final idrToUsd = CurrencyFormatter.convert(usdToIdr, 'IDR', 'USD');

        expect(idrToUsd, closeTo(100, 0.01));
      });

      test('should maintain precision in conversions', () {
        CurrencyFormatter.setExchangeRate(16842.65);

        final result = CurrencyFormatter.convert(1, 'USD', 'IDR');

        expect(result, 16842.65);
      });
    });

    group('Locale Support', () {
      test('should format with Indonesian locale', () {
        final result = CurrencyFormatter.format(
          1500000,
          locale: 'id',
          currencyCode: 'IDR',
        );

        expect(result, contains('Rp'));
        expect(result, contains('1.500.000'));
      });

      test('should format with English locale', () {
        final result = CurrencyFormatter.format(
          1500.50,
          locale: 'en',
          currencyCode: 'USD',
        );

        expect(result, contains('\$'));
        expect(result, contains('1,500.50'));
      });
    });
  });
}
