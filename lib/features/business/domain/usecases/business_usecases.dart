import '../../../../core/usecase/usecase.dart';
import '../entities/business_entity.dart';
import '../entities/business_member_entity.dart';
import '../entities/discovered_business_entity.dart';
import '../repositories/business_repository.dart';

class GetDiscoveredBusinessesUseCase implements UseCase<List<DiscoveredBusinessEntity>, String> {
  final BusinessRepository repository;
  GetDiscoveredBusinessesUseCase(this.repository);

  @override
  Future<List<DiscoveredBusinessEntity>> call(String mobileNumber) {
    return repository.getDiscoveredBusinesses(mobileNumber);
  }
}

class GetUserBusinessesUseCase implements UseCase<List<BusinessEntity>, String> {
  final BusinessRepository repository;
  GetUserBusinessesUseCase(this.repository);

  @override
  Future<List<BusinessEntity>> call(String userId) {
    return repository.getUserBusinesses(userId);
  }
}

class CreateBusinessParams {
  final String userId;
  final String businessName;
  final String businessType;
  final String mobileNumber;
  final String email;
  final String address;
  final String gstNumber;
  final String? userName;
  final String? userMobile;

  CreateBusinessParams({
    required this.userId,
    required this.businessName,
    required this.businessType,
    required this.mobileNumber,
    required this.email,
    required this.address,
    required this.gstNumber,
    this.userName,
    this.userMobile,
  });
}

class CreateBusinessUseCase implements UseCase<BusinessEntity, CreateBusinessParams> {
  final BusinessRepository repository;
  CreateBusinessUseCase(this.repository);

  @override
  Future<BusinessEntity> call(CreateBusinessParams params) {
    return repository.createBusiness(
      userId: params.userId,
      businessName: params.businessName,
      businessType: params.businessType,
      mobileNumber: params.mobileNumber,
      email: params.email,
      address: params.address,
      gstNumber: params.gstNumber,
      userName: params.userName,
      userMobile: params.userMobile,
    );
  }
}

class GetBusinessMembersUseCase implements UseCase<List<BusinessMemberEntity>, String> {
  final BusinessRepository repository;
  GetBusinessMembersUseCase(this.repository);

  @override
  Future<List<BusinessMemberEntity>> call(String businessId) {
    return repository.getBusinessMembers(businessId);
  }
}

class AddBusinessPartnerParams {
  final String businessId;
  final String partnerName;
  final String role;
  AddBusinessPartnerParams({required this.businessId, required this.partnerName, required this.role});
}

class AddBusinessPartnerUseCase implements UseCase<bool, AddBusinessPartnerParams> {
  final BusinessRepository repository;
  AddBusinessPartnerUseCase(this.repository);

  @override
  Future<bool> call(AddBusinessPartnerParams params) {
    return repository.addBusinessPartner(params.businessId, params.partnerName, params.role);
  }
}

class RemoveBusinessPartnerUseCase implements UseCase<bool, String> {
  final BusinessRepository repository;
  RemoveBusinessPartnerUseCase(this.repository);

  @override
  Future<bool> call(String memberId) {
    return repository.removeBusinessPartner(memberId);
  }
}

class UpdateBusinessNameParams {
  final String businessId;
  final String newName;
  UpdateBusinessNameParams({required this.businessId, required this.newName});
}

class UpdateBusinessNameUseCase implements UseCase<bool, UpdateBusinessNameParams> {
  final BusinessRepository repository;
  UpdateBusinessNameUseCase(this.repository);

  @override
  Future<bool> call(UpdateBusinessNameParams params) {
    return repository.updateBusinessName(params.businessId, params.newName);
  }
}
