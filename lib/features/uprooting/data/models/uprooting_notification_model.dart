import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';

class UprootingNotificationModel extends UprootingNotificationEntity {
  UprootingNotificationModel({
    required super.id,
    super.serial,
    super.notificationDate,
    super.shippingStartDate,
    super.contractId,
    super.agriculturalArea,
    super.numberOfMoves,
    super.totalQuantity,
    super.supplyProgram,
    super.seasonId,
    super.status,
    super.plantingDate,
    super.contractCode,
    super.farmerNationalId,
    super.farmerName,
    super.agriculturalEngineerMobile,
    super.agriculturalEngineerName,
  });

  factory UprootingNotificationModel.fromJson(Map<String, dynamic> json) {
    return UprootingNotificationModel(
      id: json['id'],
      serial: json['serial'],
      notificationDate: json['notificationDate'],
      shippingStartDate: json['shippingStartDate'],
      contractId: json['contractId'],
      agriculturalArea: json['agriculturalArea'],
      numberOfMoves: json['numberOfMoves'],
      totalQuantity: json['totalQuantity'],
      supplyProgram: json['supplyProgram'],
      seasonId: json['seasonId'],
      status: json['status'],
      plantingDate: json['plantingDate'],
      contractCode: json['contractCode'],
      farmerNationalId: json['farmerNationalId'],
      farmerName: json['farmerName'],
      agriculturalEngineerMobile: json['agriculturalEngineerMobile'],
      agriculturalEngineerName: json['agriculturalEngineerName'],
    );
  }

  UprootingNotificationEntity toEntity() {
    return UprootingNotificationEntity(
      id: id,
      serial: serial,
      notificationDate: notificationDate,
      shippingStartDate: shippingStartDate,
      contractId: contractId,
      agriculturalArea: agriculturalArea,
      numberOfMoves: numberOfMoves,
      totalQuantity: totalQuantity,
      supplyProgram: supplyProgram,
      seasonId: seasonId,
      status: status,
      plantingDate: plantingDate,
      contractCode: contractCode,
      farmerNationalId: farmerNationalId,
      farmerName: farmerName,
      agriculturalEngineerMobile: agriculturalEngineerMobile,
      agriculturalEngineerName: agriculturalEngineerName,
    );
  }
}
