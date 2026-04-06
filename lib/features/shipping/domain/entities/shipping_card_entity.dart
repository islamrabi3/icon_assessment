class ShippingCardEntity {
  final int id;
  final String? cardCode;
  final String? supplyDate;
  final String? vehicleType;
  final String? vehicleNumber;
  final String? driverName;
  final num? netWeight;
  final num? emptyWeight;
  final num? standWeight;
  final num? sugarPercentage;
  final num? impurityPercentage;
  final String? createdDate;
  final int? contractId;
  final String? contractCode;
  final int? farmerId;
  final String? farmerName;
  final int? agriculturalEngineerId;
  final String? agriculturalEngineerName;
  final bool? displayOnMobileApp;
  final String? type;

  ShippingCardEntity({
    required this.id,
    this.cardCode,
    this.supplyDate,
    this.vehicleType,
    this.vehicleNumber,
    this.driverName,
    this.netWeight,
    this.emptyWeight,
    this.standWeight,
    this.sugarPercentage,
    this.impurityPercentage,
    this.createdDate,
    this.contractId,
    this.contractCode,
    this.farmerId,
    this.farmerName,
    this.agriculturalEngineerId,
    this.agriculturalEngineerName,
    this.displayOnMobileApp,
    this.type,
  });
}
