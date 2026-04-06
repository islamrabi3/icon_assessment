import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/repositories/uprooting_repository.dart';

class GetContractUprootingNotificationsUseCase
    implements BaseUsecase<List<UprootingNotificationEntity>, int> {
  final UprootingRepository uprootingRepository;

  GetContractUprootingNotificationsUseCase(this.uprootingRepository);

  @override
  Future<Either<Failure, List<UprootingNotificationEntity>>> call(
    int params,
  ) async {
    return await uprootingRepository.getContractUprootingNotifications(params);
  }
}
