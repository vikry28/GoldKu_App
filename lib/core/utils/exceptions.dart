class TransactionLimitException implements Exception {
  final String message;
  TransactionLimitException(this.message);
  @override
  String toString() => message;
}
