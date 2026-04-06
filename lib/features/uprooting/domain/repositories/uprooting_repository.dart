import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_response_entity.dart';

abstract class UprootingRepository {
  Future<Either<Failure, UprootingNotificationResponseEntity>>
  getUprootingNotifications(int page, {String? notificationDate});

  Future<Either<Failure, List<UprootingNotificationEntity>>>
  getContractUprootingNotifications(int contractId);

  Future<Either<Failure, UprootingNotificationEntity>>
  getUprootingNotificationDetails(int contractId, int notificationId);
}
