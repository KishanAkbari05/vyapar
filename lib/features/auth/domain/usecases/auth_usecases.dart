import '../../../../core/usecase/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RequestOtpUseCase implements UseCase<bool, String> {
  final AuthRepository repository;
  RequestOtpUseCase(this.repository);

  @override
  Future<bool> call(String mobileNumber) {
    return repository.requestOtp(mobileNumber);
  }
}

class VerifyOtpParams {
  final String mobileNumber;
  final String otpCode;
  VerifyOtpParams({required this.mobileNumber, required this.otpCode});
}

class VerifyOtpUseCase implements UseCase<UserEntity?, VerifyOtpParams> {
  final AuthRepository repository;
  VerifyOtpUseCase(this.repository);

  @override
  Future<UserEntity?> call(VerifyOtpParams params) {
    return repository.verifyOtp(params.mobileNumber, params.otpCode);
  }
}

class GetCurrentUserUseCase implements UseCase<UserEntity?, NoParams> {
  final AuthRepository repository;
  GetCurrentUserUseCase(this.repository);

  @override
  Future<UserEntity?> call(NoParams params) {
    return repository.getCurrentUser();
  }
}
