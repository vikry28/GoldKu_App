// ignore_for_file: overridden_fields

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    super.email,
    super.phoneNumber,
    super.name,
    super.photoUrl,
    this.bio,
    this.address,
    this.createdAt,
    super.isFaceVerified = false,
    super.isEmailVerified = false,
    super.fcmToken,
    super.cif,
    super.goldAccountNumber,
    super.goldkuPayCardNumber,
    super.outlet,
  });

  @override
  final String? bio;
  @override
  final String? address;
  @override
  final DateTime? createdAt;

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      id: user.uid,
      email: user.email,
      phoneNumber: user.phoneNumber,
      name: user.displayName,
      photoUrl: user.photoURL,
      isEmailVerified: user.emailVerified,
    );
  }

  UserEntity toEntity() => this;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      name: json['name'] as String?,
      photoUrl: json['photoUrl'] as String?,
      bio: json['bio'] as String?,
      address: json['address'] as String?,
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is Timestamp
                ? (json['createdAt'] as Timestamp).toDate()
                : (json['createdAt'] is String
                      ? DateTime.tryParse(json['createdAt'] as String)
                      : null))
          : null,
      isFaceVerified: json['isFaceVerified'] as bool? ?? false,
      isEmailVerified: json['isEmailVerified'] as bool? ?? false,
      fcmToken: json['fcmToken'] as String?,
      cif: json['cif'] as String?,
      goldAccountNumber: json['goldAccountNumber'] as String?,
      goldkuPayCardNumber: json['goldkuPayCardNumber'] as String?,
      outlet: json['outlet'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phoneNumber': phoneNumber,
      'name': name,
      'photoUrl': photoUrl,
      'bio': bio,
      'address': address,
      'createdAt': createdAt?.toIso8601String(),
      'isFaceVerified': isFaceVerified,
      'isEmailVerified': isEmailVerified,
      'fcmToken': fcmToken,
      'cif': cif,
      'goldAccountNumber': goldAccountNumber,
      'goldkuPayCardNumber': goldkuPayCardNumber,
      'outlet': outlet,
    };
  }

  @override
  UserModel copyWith({
    String? id,
    String? email,
    String? phoneNumber,
    String? name,
    String? photoUrl,
    String? bio,
    String? address,
    DateTime? createdAt,
    bool? isFaceVerified,
    bool? isEmailVerified,
    String? fcmToken,
    String? cif,
    String? goldAccountNumber,
    String? goldkuPayCardNumber,
    String? outlet,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      bio: bio ?? this.bio,
      address: address ?? this.address,
      createdAt: createdAt ?? this.createdAt,
      isFaceVerified: isFaceVerified ?? this.isFaceVerified,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      fcmToken: fcmToken ?? this.fcmToken,
      cif: cif ?? this.cif,
      goldAccountNumber: goldAccountNumber ?? this.goldAccountNumber,
      goldkuPayCardNumber: goldkuPayCardNumber ?? this.goldkuPayCardNumber,
      outlet: outlet ?? this.outlet,
    );
  }
}
