import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/repositories/uprooting_repository.dart';

class GetUprootingNotificationDetailsUseCase
    implements
        BaseUsecase<UprootingNotificationEntity,
            GetUprootingNotificationDetailsParams> {
  final UprootingRepository uprootingRepository;

  GetUprootingNotificationDetailsUseCase(this.uprootingRepository);

  @override
  Future<Either<Failure, UprootingNotificationEntity>> call(
    GetUprootingNotificationDetailsParams params,
  ) async {
    return await uprootingRepository.getUprootingNotificationDetails(
      params.contractId,
      params.notificationId,
    );
  }
}

class GetUprootingNotificationDetailsParams {
  final int contractId;
  final int notificationId;

  GetUprootingNotificationDetailsParams({
    required this.contractId,
    required this.notificationId,
  });
}
