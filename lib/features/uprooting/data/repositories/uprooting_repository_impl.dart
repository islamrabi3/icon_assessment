import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/uprooting/data/data_sources/uprooting_data_source.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_response_entity.dart';
import 'package:icon_assessment/features/uprooting/domain/repositories/uprooting_repository.dart';

class UprootingRepositoryImpl implements UprootingRepository {
  final UprootingDataSource uprootingDataSource;

  UprootingRepositoryImpl(this.uprootingDataSource);

  @override
  Future<Either<Failure, UprootingNotificationResponseEntity>>
      getUprootingNotifications(int page, {String? notificationDate}) async {
    try {
      final result = await uprootingDataSource.getUprootingNotifications(
        page,
        notificationDate: notificationDate,
      );
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.message ?? AppStrings.failedToFetchNotifications),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UprootingNotificationEntity>>>
      getContractUprootingNotifications(int contractId) async {
    try {
      final result =
          await uprootingDataSource.getContractUprootingNotifications(contractId);
      return Right(result.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.message ?? AppStrings.failedToFetchContractNotifications,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UprootingNotificationEntity>>
      getUprootingNotificationDetails(int contractId, int notificationId) async {
    try {
      final result = await uprootingDataSource.getUprootingNotificationDetails(
        contractId,
        notificationId,
      );
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.message ?? AppStrings.failedToFetchNotificationDetails),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}