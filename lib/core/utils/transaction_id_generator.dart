import 'dart:math';

class TransactionIdGenerator {
  /// Generates a human-readable transaction ID with a prefix, timestamp fragment, and random number
  /// Examples: #GK-BUY-240123-38291074, etc.
  static String generate(String prefix) {
    final now = DateTime.now();
    final timestampFragment =
        '${now.year.toString().substring(2)}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';

    final random = Random();
    // 8-digit random number to significantly reduce collision risk
    final number = 10000000 + random.nextInt(90000000);

    return '#$prefix-$timestampFragment-$number';
  }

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
      case 'transfer_in':
      case 'transfer_out':
        return 'GK-TRF';
      default:
        return 'GK';
    }
  }
}
