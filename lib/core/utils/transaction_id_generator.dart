import 'dart:math';

class TransactionIdGenerator {
  /// Generates a human-readable transaction ID with a prefix and a random number
  /// Examples: #GK-293849, #GK-SELL-382910, etc.
  static String generate(String prefix) {
    final random = Random();
    final number = 100000 + random.nextInt(900000); // 6-digit random number
    return '#$prefix-$number';
  }

  /// Maps internal transaction types to display prefixes
  static String getPrefixFromType(String type) {
    switch (type.toLowerCase()) {
      case 'buy':
      case 'buy_gold':
        return 'GK-BUY';
      case 'sell':
      case 'sell_gold':
        return 'GK-SELL';
      case 'topup':
        return 'GK-TOP';
      case 'withdrawal':
        return 'GK-WD';
      case 'transfer':
        return 'GK-TRF';
      default:
        return 'GK';
    }
  }
}
