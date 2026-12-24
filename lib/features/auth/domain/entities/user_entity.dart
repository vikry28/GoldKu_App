class UserEntity {
  final String id;
  final String? email;
  final String? phoneNumber;
  final String? name;
  final String? photoUrl;
  final String? bio;
  final String? address;
  final DateTime? createdAt;
  final bool isFaceVerified;
  final bool isEmailVerified;
  final String? fcmToken;
  final String? cif;
  final String? goldAccountNumber;
  final String? goldkuPayCardNumber;
  final String? outlet;

  const UserEntity({
    required this.id,
    this.email,
    this.phoneNumber,
    this.name,
    this.photoUrl,
    this.bio,
    this.address,
    this.createdAt,
    this.isFaceVerified = false,
    this.isEmailVerified = false,
    this.fcmToken,
    this.cif,
    this.goldAccountNumber,
    this.goldkuPayCardNumber,
    this.outlet,
  });

  UserEntity copyWith({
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
    return UserEntity(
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
