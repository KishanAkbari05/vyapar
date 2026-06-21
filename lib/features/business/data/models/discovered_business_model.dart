import '../../domain/entities/discovered_business_entity.dart';

class DiscoveredBusinessModel extends DiscoveredBusinessEntity {
  DiscoveredBusinessModel({
    required super.id,
    required super.name,
    required super.activePartners,
  });

  factory DiscoveredBusinessModel.fromJson(Map<String, dynamic> json) {
    return DiscoveredBusinessModel(
      id: json['id'] as String,
      name: json['name'] as String,
      activePartners: json['activePartners'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'activePartners': activePartners,
    };
  }
}
