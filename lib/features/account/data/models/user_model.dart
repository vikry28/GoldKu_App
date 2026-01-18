// ignore_for_file: overridden_fields

import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import '../../../auth/domain/entities/user_entity.dart' as auth;

class UserModel extends auth.UserEntity {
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
  });

  @override
  final String? bio;
  @override
  final String? address;
  @override
  final DateTime? createdAt;

  factory UserModel.fromFirebaseUser(firebase_auth.User user) {
    return UserModel(
      id: user.uid,
      email: user.email,
      phoneNumber: user.phoneNumber,
      name: user.displayName,
      photoUrl: user.photoURL,
      isEmailVerified: user.emailVerified,
    );
  }

  auth.UserEntity toEntity() => this;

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
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? phoneNumber,
    String? name,
    Object? photoUrl = _sentinel,
    Object? bio = _sentinel,
    Object? address = _sentinel,
    DateTime? createdAt,
    bool? isFaceVerified,
    bool? isEmailVerified,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      photoUrl: photoUrl == _sentinel ? this.photoUrl : photoUrl as String?,
      bio: bio == _sentinel ? this.bio : bio as String?,
      address: address == _sentinel ? this.address : address as String?,
      createdAt: createdAt ?? this.createdAt,
      isFaceVerified: isFaceVerified ?? this.isFaceVerified,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    );
  }

  static const _sentinel = Object();
}
