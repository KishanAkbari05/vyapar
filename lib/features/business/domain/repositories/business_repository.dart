import '../entities/business_entity.dart';
import '../entities/business_member_entity.dart';
import '../entities/discovered_business_entity.dart';

abstract class BusinessRepository {
  Future<List<DiscoveredBusinessEntity>> getDiscoveredBusinesses(String mobileNumber);
  Future<List<BusinessEntity>> getUserBusinesses(String userId);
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
  });
  Future<List<BusinessMemberEntity>> getBusinessMembers(String businessId);
  Future<bool> addBusinessPartner(String businessId, String partnerName, String role);
  Future<bool> removeBusinessPartner(String memberId);
  Future<bool> updateBusinessName(String businessId, String newName);
}
