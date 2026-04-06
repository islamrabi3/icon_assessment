import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_response_entity.dart';

abstract class ShippingRepository {
  Future<Either<Failure, ShippingCardResponseEntity>> getShippingCards(
      int page, String filter);
  Future<Either<Failure, List<ShippingCardEntity>>> getContractShippingCards(
      int contractId, String filter);
  Future<Either<Failure, ShippingCardEntity>> getShippingCardDetails(int id);
}