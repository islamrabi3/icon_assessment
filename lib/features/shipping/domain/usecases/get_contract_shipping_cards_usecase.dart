import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/entities/shipping_card_entity.dart';
import 'package:icon_assessment/features/shipping/domain/repositories/shipping_repository.dart';

class GetContractShippingCardsUseCase
    implements BaseUsecase<List<ShippingCardEntity>, GetContractShippingCardsParams> {
  final ShippingRepository repository;

  GetContractShippingCardsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ShippingCardEntity>>> call(
      GetContractShippingCardsParams params) async {
    return await repository.getContractShippingCards(
        params.contractId, params.filter);
  }
}

class GetContractShippingCardsParams {
  final int contractId;
  final String filter;

  GetContractShippingCardsParams(
      {required this.contractId, required this.filter});
}
