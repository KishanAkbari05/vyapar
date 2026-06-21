import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<bool> requestOtp(String mobileNumber);
  Future<UserEntity?> verifyOtp(String mobileNumber, String otpCode);
  Future<UserEntity?> getCurrentUser();
}
