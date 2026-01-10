class UserEntity {
  final String id;
  final String? email;
  final String? phoneNumber;
  final String? name;
  final String? photoUrl;
  final String? bio;
  final String? address;
  final DateTime? createdAt;

  const UserEntity({
    required this.id,
    this.email,
    this.phoneNumber,
    this.name,
    this.photoUrl,
    this.bio,
    this.address,
    this.createdAt,
  });
}
