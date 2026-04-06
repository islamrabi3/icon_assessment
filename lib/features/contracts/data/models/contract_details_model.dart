import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';

class ContractDetailsModel extends ContractDetailsEntity {
  ContractDetailsModel({
    required super.id,
    required super.code,
    required super.farmerName,
    required super.farmerNationalId,
    required super.farmerMobile,
    required super.agriculturalEngineerName,
    required super.agriculturalEngineerMobile,
    required super.representativeName,
    required super.representativeMobile,
    required super.agriculturalRegionName,
    required super.agriculturalAssociationName,
    required super.harvestDate,
    required super.plantingDate,
    required super.agriculturalArea,
    required super.farmerActivationKey,
    required super.expectedQuantity,
  });

  factory ContractDetailsModel.fromJson(Map<String, dynamic> json) {
    return ContractDetailsModel(
      id: json['id'],
      code: json['code'],
      farmerName: json['farmerName'],
      farmerNationalId: json['farmerNationalId'],
      farmerMobile: json['farmerMobile'],
      agriculturalEngineerName: json['agriculturalEngineerName'],
      agriculturalEngineerMobile: json['agriculturalEngineerMobile'],
      representativeName: json['representativeName'],
      representativeMobile: json['representativeMobile'],
      agriculturalRegionName: json['agriculturalRegionName'],
      agriculturalAssociationName: json['agriculturalAssociationName'],
      harvestDate: json['harvestDate'],
      plantingDate: json['plantingDate'],
      agriculturalArea: json['agriculturalArea'],
      farmerActivationKey: json['farmerActivationKey'],
      expectedQuantity: json['expectedQuantity'],
    );
  }

  ContractDetailsEntity toEntity() {
    return ContractDetailsEntity(
      id: id,
      code: code,
      farmerName: farmerName,
      farmerNationalId: farmerNationalId,
      farmerMobile: farmerMobile,
      agriculturalEngineerName: agriculturalEngineerName,
      agriculturalEngineerMobile: agriculturalEngineerMobile,
      representativeName: representativeName,
      representativeMobile: representativeMobile,
      agriculturalRegionName: agriculturalRegionName,
      agriculturalAssociationName: agriculturalAssociationName,
      harvestDate: harvestDate,
      plantingDate: plantingDate,
      agriculturalArea: agriculturalArea,
      farmerActivationKey: farmerActivationKey,
      expectedQuantity: expectedQuantity,
    );
  }
}