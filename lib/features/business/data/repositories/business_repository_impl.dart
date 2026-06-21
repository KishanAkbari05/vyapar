import '../../../../core/database/in_memory_database.dart';
import '../../domain/entities/business_entity.dart';
import '../../domain/entities/business_member_entity.dart';
import '../../domain/entities/discovered_business_entity.dart';
import '../../domain/repositories/business_repository.dart';
import '../models/business_model.dart';
import '../models/business_member_model.dart';
import '../models/discovered_business_model.dart';

class BusinessRepositoryImpl implements BusinessRepository {
  final InMemoryDatabase _db = InMemoryDatabase.instance;

  @override
  Future<List<DiscoveredBusinessEntity>> getDiscoveredBusinesses(String mobileNumber) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Find business member records matching the mobile number
    List<String> matchedBizIds = _db.businessMembers
        .where((m) => m['mobile_number'] == mobileNumber && m['is_active'] == true)
        .map((m) => m['business_id'] as String)
        .toList();
        
    return _db.businesses
        .where((b) => matchedBizIds.contains(b['business_id']) || b['created_by_user_id'] == 'USR001')
        .map((b) {
          // Count active partners in members table (which is all active members other than Owner)
          int activePartnerCount = _db.businessMembers
              .where((m) => m['business_id'] == b['business_id'] && m['is_active'] == true && m['user_id'] != b['created_by_user_id'])
              .length;
          
          return DiscoveredBusinessModel(
            id: b['business_id'] as String,
            name: b['business_name'] as String,
            activePartners: "$activePartnerCount Active Partners",
          );
        }).toList();
  }

  @override
  Future<List<BusinessEntity>> getUserBusinesses(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Find businesses where user is a member
    List<String> userBizIds = _db.businessMembers
        .where((m) => m['user_id'] == userId && m['is_active'] == true)
        .map((m) => m['business_id'] as String)
        .toList();
        
    return _db.businesses
        .where((b) => userBizIds.contains(b['business_id']))
        .map((b) => BusinessModel.fromJson(b))
        .toList();
  }

  @override
  Future<BusinessEntity> createBusiness({
    required String userId,
    required String businessName,
    required String businessType,
    required String mobileNumber,
    required String email,
    required String address,
    required String gstNumber,
    String? userName,
    String? userMobile,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final now = DateTime.now();
    String targetUserId = userId;

    if (userMobile != null && userMobile.isNotEmpty) {
      // 1. Check if user already exists
      final existingUserIndex = _db.users.indexWhere((u) => u['mobile_number'] == userMobile);
      if (existingUserIndex != -1) {
        // User profile already exists!
        final existingUser = _db.users[existingUserIndex];
        targetUserId = existingUser['user_id'] as String;

        // Mark this user as the active user
        for (var u in _db.users) {
          u['is_active'] = u['user_id'] == targetUserId;
        }

        // Check if user is already connected to any businesses
        final memberships = _db.businessMembers.where((m) => m['user_id'] == targetUserId && m['is_active'] == true).toList();
        if (memberships.isNotEmpty) {
          // Retrieve first business and return it
          final existingBizId = memberships.first['business_id'] as String;
          final existingBiz = _db.businesses.firstWhere((b) => b['business_id'] == existingBizId);
          
          // Make it active
          for (var b in _db.businesses) {
            b['is_active'] = b['business_id'] == existingBizId;
          }
          return BusinessModel.fromJson(existingBiz);
        }
      } else {
        // Create user profile since it doesn't exist
        targetUserId = 'USR${(_db.users.length + 1).toString().padLeft(3, '0')}';
        _db.users.add({
          'user_id': targetUserId,
          'name': userName ?? 'New User',
          'mobile_number': userMobile,
          'is_active': true,
          'created_at': now,
          'updated_at': now,
        });

        // Mark this user as active
        for (var u in _db.users) {
          u['is_active'] = u['user_id'] == targetUserId;
        }
      }
    }

    // 2. Create the new business
    final newBizId = 'BIZ${(_db.businesses.length + 1).toString().padLeft(3, '0')}';
    final bizMap = {
      'business_id': newBizId,
      'business_name': businessName,
      'description': businessType,
      'is_active': true,
      'is_deleted': false,
      'created_by_user_id': targetUserId,
      'created_at': now,
      'updated_at': now,
    };
    _db.businesses.add(bizMap);

    // Make it active
    for (var b in _db.businesses) {
      b['is_active'] = b['business_id'] == newBizId;
    }

    // 3. Link creator as Owner
    final memberId = 'MBR${(_db.businessMembers.length + 1).toString().padLeft(3, '0')}';
    _db.businessMembers.add({
      'business_member_id': memberId,
      'business_id': newBizId,
      'user_id': targetUserId,
      'mobile_number': userMobile ?? '',
      'added_by_user_id': targetUserId,
      'is_active': true,
      'is_deleted': false,
      'created_at': now,
      'updated_at': now,
    });

    return BusinessModel.fromJson(bizMap);
  }

  @override
  Future<List<BusinessMemberEntity>> getBusinessMembers(String businessId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    return _db.businessMembers
        .where((m) => m['business_id'] == businessId && m['is_active'] == true)
        .map((m) => BusinessMemberModel.fromJson(m))
        .toList();
  }

  @override
  Future<bool> addBusinessPartner(String businessId, String partnerName, String role) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Create new user for partner
    final newUserId = 'USR${(_db.users.length + 1).toString().padLeft(3, '0')}';
    final now = DateTime.now();
    
    _db.users.add({
      'user_id': newUserId,
      'name': partnerName,
      'mobile_number': '',
      'is_active': true,
      'created_at': now,
      'updated_at': now,
    });
    
    final newMemberId = 'MBR${(_db.businessMembers.length + 1).toString().padLeft(3, '0')}';
    _db.businessMembers.add({
      'business_member_id': newMemberId,
      'business_id': businessId,
      'user_id': newUserId,
      'mobile_number': '',
      'added_by_user_id': 'USR001',
      'is_active': true,
      'is_deleted': false,
      'created_at': now,
      'updated_at': now,
    });
    
    return true;
  }

  @override
  Future<bool> removeBusinessPartner(String memberId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    int index = _db.businessMembers.indexWhere((m) => (m['business_member_id'] ?? m['member_id']) == memberId);
    if (index != -1) {
      _db.businessMembers[index]['is_active'] = false;
      _db.businessMembers[index]['is_deleted'] = true;
      return true;
    }
    return false;
  }

  @override
  Future<bool> updateBusinessName(String businessId, String newName) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    int index = _db.businesses.indexWhere((b) => b['business_id'] == businessId);
    if (index != -1) {
      _db.businesses[index]['business_name'] = newName;
      _db.businesses[index]['updated_at'] = DateTime.now();
      _db.businesses.refresh(); // Trigger observable refresh
      return true;
    }
    return false;
  }
}
