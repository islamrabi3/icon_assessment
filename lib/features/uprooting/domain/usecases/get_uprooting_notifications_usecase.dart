import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_response_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/repositories/uprooting_repository.dart';

class GetUprootingNotificationsUseCase
    implements
        BaseUsecase<UprootingNotificationResponseEntity, UprootingParams> {
  final UprootingRepository uprootingRepository;

  GetUprootingNotificationsUseCase(this.uprootingRepository);

  @override
  Future<Either<Failure, UprootingNotificationResponseEntity>> call(
    UprootingParams params,
  ) async {
    return await uprootingRepository.getUprootingNotifications(
      params.page,
      notificationDate: params.notificationDate,
    );
  }
}

class UprootingParams {
  final int page;
  final String? notificationDate;

  UprootingParams({required this.page, this.notificationDate});
}
