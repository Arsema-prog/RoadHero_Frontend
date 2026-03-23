class UserEntity {
  final int id;
  final String phoneNumber;
  final String fullName;
  final String role;
  final String? email;

  UserEntity({
    required this.id,
    required this.phoneNumber,
    required this.fullName,
    required this.role,
    this.email,
  });
}