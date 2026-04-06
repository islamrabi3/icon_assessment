class ContractDetailsEntity {
  final int id;
  final String code;
  final String farmerName;
  final String farmerNationalId;
  final String farmerMobile;
  final String agriculturalEngineerName;
  final String agriculturalEngineerMobile;
  final String representativeName;
  final String representativeMobile;
  final String agriculturalRegionName;
  final String agriculturalAssociationName;
  final String harvestDate;
  final String plantingDate;
  final num agriculturalArea;
  final String? farmerActivationKey;
  final num expectedQuantity;

  ContractDetailsEntity({
    required this.id,
    required this.code,
    required this.farmerName,
    required this.farmerNationalId,
    required this.farmerMobile,
    required this.agriculturalEngineerName,
    required this.agriculturalEngineerMobile,
    required this.representativeName,
    required this.representativeMobile,
    required this.agriculturalRegionName,
    required this.agriculturalAssociationName,
    required this.harvestDate,
    required this.plantingDate,
    required this.agriculturalArea,
    required this.farmerActivationKey,
    required this.expectedQuantity,
  });
}
