enum PaymentType { bankTransfer, eWallet, retail, qris, creditCard }

class PaymentMethod {
  final String id;
  final String name;
  final String description;
  final PaymentType type;
  final String iconPath; // Path to asset
  final double adminFee; // Can be flat amount or percentage
  final bool isMaintenance;
  final bool isActive;

  const PaymentMethod({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.iconPath,
    this.adminFee = 0,
    this.isMaintenance = false,
    this.isActive = true,
  });

  /// Check if payment method is available for use
  bool get isAvailable => isActive && !isMaintenance;
}
