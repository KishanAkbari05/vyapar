class UserEntity {
  final String userId;
  final String name;
  final String mobileNumber;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserEntity({
    required this.userId,
    required this.name,
    required this.mobileNumber,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
}
