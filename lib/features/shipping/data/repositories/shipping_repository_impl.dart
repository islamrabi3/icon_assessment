import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/shipping/data/data_sources/shipping_data_source.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_response_entity.dart';
import 'package:icon_assessment/features/shipping/domain/repositories/shipping_repository.dart';

class ShippingRepositoryImpl implements ShippingRepository {
  final ShippingDataSource shippingDataSource;

  ShippingRepositoryImpl(this.shippingDataSource);

  @override
  Future<Either<Failure, ShippingCardResponseEntity>> getShippingCards(
      int page, String filter) async {
    try {
      final result = await shippingDataSource.getShippingCards(page, filter);
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.message ?? AppStrings.failedToFetchShippingCards),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ShippingCardEntity>>> getContractShippingCards(
      int contractId, String filter) async {
    try {
      final result = await shippingDataSource.getContractShippingCards(
          contractId, filter);
      return Right(result.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return Left(
        ServerFailure(
          e.message ?? AppStrings.failedToFetchContractShippingCards,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ShippingCardEntity>> getShippingCardDetails(
      int id) async {
    try {
      final result = await shippingDataSource.getShippingCardDetails(id);
      return Right(result.toEntity());
    } on DioException catch (e) {
      return Left(
        ServerFailure(e.message ?? AppStrings.failedToFetchShippingCardDetails),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}