import '../../domain/entities/bank_account.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BankAccountModel extends BankAccount {
  BankAccountModel({
    required super.id,
    required super.bankName,
    required super.accountNumber,
    required super.ownerName,
    super.isVerified,
    super.addedAt,
    super.verifiedAt,
    super.verificationRequestedAt,
    super.verificationDueAt,
  });

  factory BankAccountModel.fromJson(Map<String, dynamic> json, String id) {
    return BankAccountModel(
      id: id,
      bankName: json['bankName'] as String,
      accountNumber: json['accountNumber'] as String,
      ownerName: json['ownerName'] as String,
      isVerified: json['isVerified'] as bool? ?? false,
      addedAt: (json['addedAt'] as Timestamp?)?.toDate(),
      verifiedAt: (json['verifiedAt'] as Timestamp?)?.toDate(),
      verificationRequestedAt: (json['verificationRequestedAt'] as Timestamp?)
          ?.toDate(),
      verificationDueAt: (json['verificationDueAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bankName': bankName,
      'accountNumber': accountNumber,
      'ownerName': ownerName,
      'isVerified': isVerified,
      'addedAt': addedAt,
      'verifiedAt': verifiedAt,
      'verificationRequestedAt': verificationRequestedAt,
      'verificationDueAt': verificationDueAt,
    };
  }

  factory BankAccountModel.fromEntity(BankAccount entity) {
    return BankAccountModel(
      id: entity.id,
      bankName: entity.bankName,
      accountNumber: entity.accountNumber,
      ownerName: entity.ownerName,
      isVerified: entity.isVerified,
      addedAt: entity.addedAt,
      verifiedAt: entity.verifiedAt,
      verificationRequestedAt: entity.verificationRequestedAt,
      verificationDueAt: entity.verificationDueAt,
    );
  }
}
