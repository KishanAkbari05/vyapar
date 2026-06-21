import '../../../../core/database/in_memory_database.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final InMemoryDatabase _db = InMemoryDatabase.instance;

  @override
  Future<bool> requestOtp(String mobileNumber) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Add an OTP record in in-memory DB
    _db.otpLogs.add({
      'otp_log_id': 'OTP${_db.otpLogs.length + 1}',
      'mobile_number': mobileNumber,
      'otp_code': '1234', // default code for dev bypass
      'purpose': 'login',
      'expires_at': DateTime.now().add(const Duration(minutes: 10)),
      'is_verified': false,
      'created_at': DateTime.now(),
    });
    
    return true;
  }

  @override
  Future<UserEntity?> verifyOtp(String mobileNumber, String otpCode) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // DEVELOPMENT BYPASS: Accept any OTP code
    // Find or create user associated with this mobile number
    var userIndex = _db.users.indexWhere((u) => u['mobile_number'] == mobileNumber);
    
    Map<String, dynamic> userMap;
    if (userIndex != -1) {
      userMap = _db.users[userIndex];
    } else {
      // Create user if not exists
      userMap = {
        'user_id': 'USR${(_db.users.length + 1).toString().padLeft(3, '0')}',
        'name': 'New User (${mobileNumber.substring(0, 3)}...)',
        'mobile_number': mobileNumber,
        'profile_image': null,
        'is_active': true,
        'created_at': DateTime.now(),
        'updated_at': DateTime.now(),
      };
      _db.users.add(userMap);
    }
    
    // Mark OTP as verified in db logs
    var otpLogIndex = _db.otpLogs.lastIndexWhere((o) => o['mobile_number'] == mobileNumber);
    if (otpLogIndex != -1) {
      _db.otpLogs[otpLogIndex]['is_verified'] = true;
    }
    
    return UserModel.fromJson(userMap);
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    if (_db.users.isEmpty) return null;
    return UserModel.fromJson(_db.users.first);
  }
}
