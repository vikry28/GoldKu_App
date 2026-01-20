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
  });
}
