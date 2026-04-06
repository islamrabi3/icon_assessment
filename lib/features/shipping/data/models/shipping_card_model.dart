import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';

class ShippingCardModel extends ShippingCardEntity {
  ShippingCardModel({
    required super.id,
    super.cardCode,
    super.supplyDate,
    super.vehicleType,
    super.vehicleNumber,
    super.driverName,
    super.netWeight,
    super.emptyWeight,
    super.standWeight,
    super.sugarPercentage,
    super.impurityPercentage,
    super.createdDate,
    super.contractId,
    super.contractCode,
    super.farmerId,
    super.farmerName,
    super.agriculturalEngineerId,
    super.agriculturalEngineerName,
    super.displayOnMobileApp,
    super.type,
  });

  factory ShippingCardModel.fromJson(Map<String, dynamic> json) {
    final contract = json['contract'];

    return ShippingCardModel(
      id: json['id'],
      cardCode: json['cardCode'],
      supplyDate: json['supplyDate'],
      vehicleType: json['vehicleType'],
      vehicleNumber: json['vehicleNumber'],
      driverName: json['driverName'],
      netWeight: json['netWeight'],
      emptyWeight: json['emptyWeight'],
      standWeight: json['standWeight'],
      sugarPercentage: json['sugarPercentage'],
      impurityPercentage: json['impurityPercentage'],
      createdDate: json['createdDate'],
      contractId: contract != null ? contract['id'] : null,
      contractCode: contract != null ? contract['code'] : null,
      farmerId: json['farmerId'],
      farmerName: json['farmerName'],
      agriculturalEngineerId: json['agriculturalEngineerId'],
      agriculturalEngineerName: json['agriculturalEngineerName'],
      displayOnMobileApp: json['displayOnMobileApp'],
      type: json['type'],
    );
  }

  ShippingCardEntity toEntity() {
    return ShippingCardEntity(
      id: id,
      cardCode: cardCode,
      supplyDate: supplyDate,
      vehicleType: vehicleType,
      vehicleNumber: vehicleNumber,
      driverName: driverName,
      netWeight: netWeight,
      emptyWeight: emptyWeight,
      standWeight: standWeight,
      sugarPercentage: sugarPercentage,
      impurityPercentage: impurityPercentage,
      createdDate: createdDate,
      contractId: contractId,
      contractCode: contractCode,
      farmerId: farmerId,
      farmerName: farmerName,
      agriculturalEngineerId: agriculturalEngineerId,
      agriculturalEngineerName: agriculturalEngineerName,
      displayOnMobileApp: displayOnMobileApp,
      type: type,
    );
  }
}
