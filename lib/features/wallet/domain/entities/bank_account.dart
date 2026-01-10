class BankAccount {
  final String id;
  final String bankName;
  final String accountNumber;
  final String ownerName;
  final bool isVerified;
  final DateTime addedAt;
  final DateTime? verifiedAt;
  final DateTime? verificationRequestedAt;
  final DateTime? verificationDueAt;

  BankAccount({
    required this.id,
    required this.bankName,
    required this.accountNumber,
    required this.ownerName,
    this.isVerified = false,
    DateTime? addedAt,
    this.verifiedAt,
    this.verificationRequestedAt,
    this.verificationDueAt,
  }) : addedAt = addedAt ?? DateTime.now();
}
