class UprootingNotificationEntity {
  final int id;
  final String? serial;
  final String? notificationDate;
  final String? shippingStartDate;
  final int? contractId;
  final num? agriculturalArea;
  final int? numberOfMoves;
  final num? totalQuantity;
  final String? supplyProgram;
  final int? seasonId;
  final String? status;
  final String? plantingDate;
  final String? contractCode;
  final String? farmerNationalId;
  final String? farmerName;
  final String? agriculturalEngineerMobile;
  final String? agriculturalEngineerName;

  UprootingNotificationEntity({
    required this.id,
    this.serial,
    this.notificationDate,
    this.shippingStartDate,
    this.contractId,
    this.agriculturalArea,
    this.numberOfMoves,
    this.totalQuantity,
    this.supplyProgram,
    this.seasonId,
    this.status,
    this.plantingDate,
    this.contractCode,
    this.farmerNationalId,
    this.farmerName,
    this.agriculturalEngineerMobile,
    this.agriculturalEngineerName,
  });
}
